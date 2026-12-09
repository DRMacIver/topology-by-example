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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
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
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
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
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic8 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic6 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic88 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic17 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact11 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact14 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact15 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact17 : Countable TopologyByExample.Appert := inferInstance
theorem fact18 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact20 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic89 _ _ _ _ _ fact16 fact1 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact21 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic6 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic21 _ _ _ fact18 fact1 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic8 _ _ fact23 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact25 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic90 _ _ _ _ fact17 fact2 fact16 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact26 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic8 _ _ fact25 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(Finite TopologyByExample.Appert) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact28 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact29 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact30 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact30 fact4 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact34 : ParacompactSpace TopologyByExample.Appert :=
  propLogic23 _ _ _ fact29 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact35 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact37 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact38 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact39 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact40 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact41 : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact42 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem fact43 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic20 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact44 : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic31 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact45 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem fact46 : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact47 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact48 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact49 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem fact50 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact51 : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact52 : R0Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact53 : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogic21 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact54 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact55 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact54 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact56 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact57 : T1Space TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact58 : T0Space TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact57 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact59 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogic17 _ _ _ fact53 fact58 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition60 : Nonempty TopologyByExample.BingHArcSpace := by
  have h102 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  exact h102
theorem fact61 : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h103 : Nonempty TopologyByExample.BingHArcSpace := condition60
  propLogic8 _ _ fact57 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact62 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic31 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact63 : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ fact42 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact64 : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact65 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogic32 _ _ _ fact62 fact56 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact66 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic26 _ _ _ fact61 fact46 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact67 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic13 _ _ _ fact51 fact66 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact68 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic19 _ _ _ fact41 fact56 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic26 _ _ _ fact42 fact56 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact70 : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact71 : T25Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem fact72 : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic19 _ _ _ fact63 fact45 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact73 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact74 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact75 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact76 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact77 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact78 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7 _ _ _ fact73 fact77 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact79 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact80 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact81 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact82 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact83 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic8 _ _ fact82 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact84 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact85 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact86 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic21 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact87 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact88 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic8 _ _ fact82 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact89 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic8 _ _ fact88 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact90 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact91 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact92 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact93 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic17 _ _ _ fact86 fact92 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition94 : Nonempty TopologyByExample.BingHBernsteinSpace := by
  have h160 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  exact h160
theorem fact95 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h161 : Nonempty TopologyByExample.BingHBernsteinSpace := condition94
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact96 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact97 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact73 fact76 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact98 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic12 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact99 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact100 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact101 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic19 _ _ _ fact87 fact76 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact102 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic12 _ _ _ fact91 fact101 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact103 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic26 _ _ _ fact95 fact80 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact104 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic13 _ _ _ fact84 fact103 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact105 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact106 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact107 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic19 _ _ _ fact96 fact74 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition108 : Nonempty TopologyByExample.LongLine := by
  have h186 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h186
theorem fact109 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h187 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact110 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact111 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact110 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact112 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h194 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact113 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact114 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact115 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact116 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h202 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h201 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact115 h202
    exact h201
theorem fact117 : T1Space TopologyByExample.LongLine :=
  propLogic8 _ _ fact116 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition118 : Nontrivial TopologyByExample.LongLine := by
  have h204 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h204
theorem fact119 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h205 : Nontrivial TopologyByExample.LongLine := condition118
  propLogic37 _ _ fact117 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact120 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact121 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h210 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact122 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact123 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact124 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic8 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact125 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact126 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact127 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic14 _ _ fact126 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact128 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact129 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic8 _ _ fact128 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact130 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h227 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact131 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact132 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact133 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact134 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h236 : Nonempty TopologyByExample.LongLine := condition108
  propLogic8 _ _ fact117 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact135 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic8 _ _ fact134 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact136 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact137 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h242 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact138 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic26 _ _ _ fact127 fact111 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact139 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h247 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact140 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact141 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact142 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact143 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact144 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic32 _ _ _ fact140 fact143 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact145 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact144 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact146 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact147 : T0Space TopologyByExample.LongLine :=
  propLogic8 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact148 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic14 _ _ fact147 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact149 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h264 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact150 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h267 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact151 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact152 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h272 : Nonempty TopologyByExample.LongLine := condition108
  propLogic0 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
theorem fact153 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact154 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact155 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact156 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact157 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact158 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact159 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact160 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic17 _ _ _ fact154 fact159 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact161 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact160 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact162 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact163 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact162 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact164 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact165 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact166 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact165 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact167 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact168 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic91 _ _ _ _ fact154 fact159 fact167 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact169 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact170 : T1Space TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact171 : T0Space TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact172 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic17 _ _ _ fact161 fact171 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition173 : Nonempty TopologyByExample.ContinuumCube := by
  have h305 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h305
theorem fact174 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h306 : Nonempty TopologyByExample.ContinuumCube := condition173
  propLogic8 _ _ fact170 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact175 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact176 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact177 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ fact176 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact178 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic17 _ _ _ fact154 fact159 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact179 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact154 fact167 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact180 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic13 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact181 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact177 fact180 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact182 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact183 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact184 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic21 _ _ _ fact159 fact183 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact185 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact163 fact169 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact176 fact169 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact187 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact188 : T25Space TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact171 fact184 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact189 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact177 fact156 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact190 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact191 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact192 : ¬(Finite ℕ) :=
  have h342 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h342
  (by
    let X := ℕ
    let h_infinite := h342
    exact (Infinite.not_finite))
theorem fact193 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact192 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact194 : ¬(TopologyByExample.ArcConnectedSpace ℕ) :=
  propLogic12 _ _ _ fact191 fact193 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℕ)))
theorem fact195 : ¬(CompactSpace ℕ) :=
  propLogic16 _ _ _ fact190 fact192 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic8 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact197 : Countable ℕ :=
  have h352 : Countable ℕ := inferInstance
  let : Countable ℕ := h352
  (by
    let X := ℕ
    let h_countable := h352
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact198 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h353 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h350 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic23 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact190 fact197 h353
    exact h350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact199 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h354 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h349 : CompletelyNormalSpace ℕ := propLogic8 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact198 h354
    exact h349
theorem fact200 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact201 : CompletelyRegularSpace ℕ :=
  propLogic8 _ _ fact200 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact202 : ¬(PreconnectedSpace ℕ) :=
  propLogic16 _ _ _ fact190 fact193 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact203 : LindelofSpace ℕ :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact204 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact203 fact195 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact205 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact206 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic8 _ _ fact205 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact207 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic8 _ _ fact206 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact208 : ExtremallyDisconnected ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact209 : T0Space ℕ :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact210 : TopologyByExample.FunctionallyHausdorffSpace ℕ :=
  propLogic17 _ _ _ fact201 fact209 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (ℕ)))
theorem fact211 : ¬(PreirreducibleSpace ℕ) :=
  propLogic32 _ _ _ fact206 fact204 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (ℕ)))
theorem fact212 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact213 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact214 : LocallyPathConnectedSpace ℕ :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact215 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact216 : NormalSpace ℕ :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact217 : ParacompactSpace ℕ :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact218 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact219 : RegularSpace ℕ :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact220 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact221 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact222 : T2Space ℕ :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact223 : T1Space ℕ :=
  propLogic8 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact224 : TotallySeparatedSpace ℕ :=
  propLogic24 _ _ _ fact200 fact209 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact225 : TotallyDisconnectedSpace ℕ :=
  propLogic8 _ _ fact224 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact226 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic20 _ _ _ fact197 fact223 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact227 : ¬(TopologyByExample.UltraconnectedSpace ℕ) :=
  propLogic26 _ _ _ fact212 fact194 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (ℕ)))
theorem fact228 : T25Space ℕ :=
  propLogic23 _ _ _ fact209 fact219 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact229 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact230 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact231 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact232 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact233 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact234 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact235 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact236 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition237 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h423 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h423
theorem fact238 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h424 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic8 _ _ fact236 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact239 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic26 _ _ _ fact238 fact231 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact240 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact235 fact239 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact241 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact242 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact243 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic22 _ _ _ fact229 fact242 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact244 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ _ fact235 fact243 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact245 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic8 _ _ fact235 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact246 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact247 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact248 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact249 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact250 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic26 _ _ _ fact250 fact247 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact252 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact236 fact251 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact253 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic8 _ _ fact250 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact254 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact255 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact256 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic8 _ _ fact236 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact257 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact256 fact248 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact258 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic19 _ _ _ fact245 fact247 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact259 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact236 fact258 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact260 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact261 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic33 _ _ _ fact256 fact260 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact262 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact263 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact264 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ _ fact262 fact263 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact265 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact266 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact267 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact268 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact269 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact270 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact271 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact272 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic8 _ _ fact271 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact273 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact272 fact264 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact274 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact270 fact273 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact275 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact264 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact276 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact271 fact275 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact277 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact278 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic8 _ _ fact262 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact279 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic8 _ _ fact278 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact280 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic16 _ _ _ fact271 fact263 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact281 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact282 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic22 _ _ _ fact272 fact263 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition283 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h496 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h496
theorem fact284 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h497 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition283
  propLogic8 _ _ fact278 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact285 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact270 fact264 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact286 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact287 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact288 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact289 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact290 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact291 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact272 fact263 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact292 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact278 fact291 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact293 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic23 _ _ _ fact279 fact290 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact294 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic8 _ _ fact293 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact295 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact296 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic33 _ _ _ fact279 fact295 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact297 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact298 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact297 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition299 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h525 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h525
theorem fact300 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h526 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition299
  propLogic8 _ _ fact298 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact301 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact302 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact303 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic36 _ _ _ fact300 fact302 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact304 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact305 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic44 _ _ _ fact300 fact304 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact306 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact307 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact306 fact301 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact308 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact309 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact297 fact308 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact310 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact300 fact309 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact311 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic12 _ _ _ fact305 fact310 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact312 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact313 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact314 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact313 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact315 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic39 _ _ _ fact300 fact314 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact316 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact313 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact317 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact316 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact318 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic39 _ _ _ fact300 fact317 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact319 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact320 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact319 fact301 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact321 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact300 fact320 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact322 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact323 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic42 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact324 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact325 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact326 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact327 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact328 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic42 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact329 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact330 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact331 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact332 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic21 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact333 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic44 _ _ _ fact300 fact332 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact334 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic44 _ _ _ fact300 fact330 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact335 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact336 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic42 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact337 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact338 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic5 _ _ fact337 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact339 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic42 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact340 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic39 _ _ _ fact174 fact153 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact341 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact174 fact155 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact342 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic42 _ _ fact174 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact343 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic44 _ _ _ fact174 fact177 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact344 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic44 _ _ _ fact174 fact176 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact345 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic42 _ _ fact174 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact346 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact347 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic42 _ _ fact174 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact349 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact350 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact351 : T1Space TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact350 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition352 : Nonempty TopologyByExample.WarsawCircle := by
  have h621 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h621
theorem fact353 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h622 : Nonempty TopologyByExample.WarsawCircle := condition352
  propLogic8 _ _ fact351 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact354 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic37 _ _ fact353 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact355 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact356 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact355 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact357 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact358 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact357 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact359 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact358 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact360 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact361 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact362 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic21 _ _ _ fact360 fact361 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact363 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact362 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact364 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact365 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact364 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact366 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact365 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact367 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact368 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact369 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact368 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact370 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact369 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact371 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic42 _ _ fact353 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact372 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact373 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic5 _ _ fact372 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact374 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact375 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact376 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact377 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact378 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic47 _ _ _ fact353 fact377 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact379 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic17 _ _ _ fact355 fact350 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact380 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact379 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact381 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact382 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact381 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact360 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact384 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact385 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h679 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h679
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h679
    exact (not_subsingleton X))
theorem fact386 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact384 fact385 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact387 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic8 _ _ fact384 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact388 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact389 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact390 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact389 fact385 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact391 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact392 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact384 fact391 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact393 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact394 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact393 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact395 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact396 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact395 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact397 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact398 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact399 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact393 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact400 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact399 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact401 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact389 fact385 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact402 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact403 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact402 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact404 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact403 fact385 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact405 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact406 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact405 fact386 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact407 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact408 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact407 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact409 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact410 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact409 fact386 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact411 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact412 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact405 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact413 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact414 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact415 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact416 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact417 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact397 fact401 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact418 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact407 fact401 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact419 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact420 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact421 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact422 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h751 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h750 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact421 h751
    exact h750
theorem fact423 : T1Space TopologyByExample.OpenLongRay :=
  propLogic8 _ _ fact422 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact424 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ fact423 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition425 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h754 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h754
theorem fact426 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h755 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition425
  propLogic8 _ _ fact424 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact427 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic37 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact428 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic37 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact429 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact430 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact426 fact429 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact431 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact432 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ fact426 fact431 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact433 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic12 _ _ _ fact430 fact432 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact434 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h769 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h768 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic8 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact421 h769
    exact h768
theorem fact435 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact436 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ _ fact434 fact422 fact435 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact437 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact426 fact436 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact438 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact422 fact435 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact439 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact426 fact438 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact440 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact441 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact442 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact443 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic8 _ _ fact442 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact444 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic41 _ _ _ fact441 fact443 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact445 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact426 fact444 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact446 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact447 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact448 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact449 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact448 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact450 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact426 fact449 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact451 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic42 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact452 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact451 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact453 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact454 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact455 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact426 fact454 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact456 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ _ fact455 fact427 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact457 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact456 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact458 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact459 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact428 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact461 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic42 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact462 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact463 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact462 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact464 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ fact426 fact463 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact465 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact466 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact422 fact435 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact467 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact426 fact466 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact468 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact469 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact426 fact468 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact470 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact422 fact435 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact471 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact426 fact470 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact472 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic42 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact473 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact472 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact474 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic42 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact475 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact472 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact476 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic42 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact477 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact478 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact456 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact479 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic3 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact480 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic37 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact481 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic37 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact482 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ _ _ fact426 fact134 fact110 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact483 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic36 _ _ _ fact479 fact482 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact484 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact485 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact484 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact486 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact426 fact134 fact429 fact485 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact487 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact479 fact486 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact488 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ _ _ fact426 fact134 fact431 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact489 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact479 fact488 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact490 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ _ fact487 fact489 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact491 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h873 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h872 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic8 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact115 h873
    exact h872
theorem fact492 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact426 fact134 fact436 fact491 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact493 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic39 _ _ _ fact479 fact492 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact494 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact495 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact494 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact496 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact426 fact134 fact444 fact495 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact497 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic39 _ _ _ fact479 fact496 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact498 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact499 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact498 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact500 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact426 fact134 fact449 fact499 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact501 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic39 _ _ _ fact479 fact500 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact502 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic42 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact503 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact502 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact504 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact426 fact134 fact454 fact494 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact505 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact479 fact504 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact506 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ _ fact505 fact480 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact507 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic5 _ _ fact506 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact508 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact509 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic5 _ _ fact481 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact510 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic42 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact511 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ _ _ fact426 fact134 fact463 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact512 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact479 fact511 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact513 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact512 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact514 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact515 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact426 fact134 fact466 fact514 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact516 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact479 fact515 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact517 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic26 _ _ _ fact126 fact110 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact518 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ _ _ fact426 fact134 fact517 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact519 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact479 fact518 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact520 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic42 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact521 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact522 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic42 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact523 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic5 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact524 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic42 _ _ fact479 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact525 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact526 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic5 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact527 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact528 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact529 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact530 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact531 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact528 fact530 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact532 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact533 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact532 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact534 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact535 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact536 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact537 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact538 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact536 fact537 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact539 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact540 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact538 fact539 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact541 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact535 fact540 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact542 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact543 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact544 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact540 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact545 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact546 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact538 fact530 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact547 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact545 fact546 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact548 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic8 _ _ fact535 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact549 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic8 _ _ fact548 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact550 : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact536 fact530 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact551 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact552 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact553 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact539 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact554 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact537 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact555 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact528 fact550 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact556 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact557 : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic8 _ _ fact556 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact558 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact536 fact556 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact559 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact560 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact554 fact540 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact561 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact536 fact530 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact562 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact528 fact561 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact563 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact556 fact550 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact564 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact561 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact565 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact541 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact566 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact536 fact553 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact567 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact568 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact569 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact570 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact571 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact572 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact573 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact571 fact572 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact574 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact570 fact573 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact575 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact576 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact575 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact577 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact578 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic59 _ _ _ _ fact569 fact571 fact577 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact579 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact580 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ _ fact578 fact579 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact581 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact582 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact583 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic8 _ _ fact582 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact584 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic32 _ _ _ fact570 fact567 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact585 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact584 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact586 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ fact568 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact587 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact578 fact586 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact588 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact573 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact589 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic19 _ _ _ fact569 fact575 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact591 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact592 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ fact576 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact593 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic32 _ _ _ fact591 fact575 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact594 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact595 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact596 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact597 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact577 fact596 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact598 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact599 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact600 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact601 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact600 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact602 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact603 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact602 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact604 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact603 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact605 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact606 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic16 _ _ _ fact601 fact605 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact607 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact602 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact608 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact603 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact609 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact610 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact609 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact611 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact612 : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact613 : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic21 _ _ _ fact611 fact612 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact614 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact615 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact609 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact616 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact615 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact617 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact618 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact617 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact619 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ fact618 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact620 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic17 _ _ _ fact613 fact619 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition621 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h1085 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h1085
theorem fact622 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h1086 : Nonempty TopologyByExample.KnasterBingHBouquet := condition621
  propLogic8 _ _ fact618 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact623 : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact624 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic19 _ _ _ fact601 fact604 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact625 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic23 _ _ _ fact618 fact601 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact626 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic9 _ _ _ fact625 fact604 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact627 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic13 _ _ _ fact600 fact626 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact628 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic26 _ _ _ fact600 fact607 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact629 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic13 _ _ _ fact611 fact628 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact630 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic13 _ _ _ fact601 fact629 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact631 : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact613 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact632 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic19 _ _ _ fact614 fact604 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact633 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic12 _ _ _ fact618 fact632 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact634 : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact635 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact620 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact636 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic19 _ _ _ fact614 fact623 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact637 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact638 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact639 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1117 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1116 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic8 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact638 h1117
    exact h1116
theorem fact640 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact641 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic8 _ _ fact640 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact642 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact643 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact642 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact644 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact643 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact645 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact642 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact646 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact647 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact646 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact648 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact646 fact644 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact649 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1133 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1132 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact638 h1133
    exact h1132
theorem fact650 : T1Space TopologyByExample.LongRay :=
  propLogic8 _ _ fact649 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact651 : T0Space TopologyByExample.LongRay :=
  propLogic8 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact652 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic19 _ _ _ fact641 fact644 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact653 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic26 _ _ _ fact647 fact644 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact654 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact652 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact655 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact656 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic19 _ _ _ fact641 fact645 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact657 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact658 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic8 _ _ fact657 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition659 : Nonempty ℕ := by
  have h1148 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1148
  have h1147 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1148
    exact (inferInstance))
  exact h1147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition660 : Nonempty (WithTopology Bool ⊤) := by
  have h1151 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1151
  have h1150 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1151
    exact (inferInstance))
  exact h1150
theorem fact661 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1149 : Nonempty ℕ := condition659
  have _h1152 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic92 _ _ _ fact195 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact662 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1155 : Nonempty ℕ := condition659
  have _h1156 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact392 («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact663 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1159 : Nonempty ℕ := condition659
  propLogic39 _ _ _ fact190 fact394 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact664 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact201 fact396 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact665 : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1164 : Nonempty ℕ := condition659
  have _h1165 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic92 _ _ _ fact202 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact666 : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic93 _ _ _ _ _ fact207 fact388 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact667 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have _h1170 : Nonempty ℕ := condition659
  propLogic78 _ _ fact401 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact668 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1173 : Nonempty ℕ := condition659
  have _h1174 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact404 («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact669 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic33 _ _ _ fact658 fact667 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact670 : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1179 : Nonempty ℕ := condition659
  have _h1180 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact411 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact671 : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1183 : Nonempty ℕ := condition659
  propLogic44 _ _ _ fact190 fact412 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact672 : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic80 _ _ _ fact217 fact388 («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact673 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1188 : Nonempty ℕ := condition659
  have _h1189 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic92 _ _ _ fact218 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact674 : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact219 fact414 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact675 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1194 : Nonempty ℕ := condition659
  have _h1195 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact391 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1198 : Nonempty ℕ := condition659
  have _h1199 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic92 _ _ _ fact221 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact677 : ¬(Subsingleton (ℕ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact667 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact678 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1204 : Nonempty ℕ := condition659
  have _h1205 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact390 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact679 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1208 : Nonempty ℕ := condition659
  have _h1209 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact416 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1212 : Nonempty ℕ := condition659
  have _h1213 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact410 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact681 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1216 : Nonempty ℕ := condition659
  have _h1217 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact417 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1220 : Nonempty ℕ := condition659
  have _h1221 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact418 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact683 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1224 : Nonempty ℕ := condition659
  have _h1225 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact419 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact684 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1228 : Nonempty ℕ := condition659
  have _h1229 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic25 _ _ _ fact420 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact200 fact395 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition686 : Nontrivial TopologyByExample.HewittStarDoubledCircle := by
  have h1234 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1234
theorem fact687 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h1235 : Nontrivial TopologyByExample.HewittStarDoubledCircle := condition686
  propLogic94 _ _ fact229 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact688 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact689 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1240 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact690 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic30 _ _ fact241 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact691 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1245 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact692 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact693 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact694 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic8 _ _ fact693 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact695 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1254 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact696 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1257 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact697 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact698 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic95 _ _ _ fact242 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact699 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic63 _ _ fact253 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact700 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic63 _ _ fact250 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact701 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1268 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact702 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact703 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact704 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact705 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1277 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact706 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1280 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact707 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic30 _ _ fact259 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact708 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic63 _ _ fact256 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact709 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1287 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact710 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1290 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact711 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1293 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact712 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1296 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact713 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1299 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact714 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1302 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact715 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1305 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition237
  propLogic0 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact716 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact717 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact718 : T1Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact719 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic20 _ _ _ fact716 fact718 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition720 : Nonempty TopologyByExample.KirchSpace := by
  have h1312 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1312
theorem fact721 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1313 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic37 _ _ fact719 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact722 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact723 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1318 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact724 : R0Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact718 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact725 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact726 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact725 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact727 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact726 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact728 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact724 fact727 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact729 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact728 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact730 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic30 _ _ fact729 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact731 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1333 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact732 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact733 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact734 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic8 _ _ fact733 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact735 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1342 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact736 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1345 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact737 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact738 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic8 _ _ fact716 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact739 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact740 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact741 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1355 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact742 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact739 fact741 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact743 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic33 _ _ _ fact738 fact742 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact744 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic95 _ _ _ fact743 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact745 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact746 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic63 _ _ fact745 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact747 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact719 fact742 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact748 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic30 _ _ fact747 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact749 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1367 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact750 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact751 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact752 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact753 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1376 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact754 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1379 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact755 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic18 _ _ _ fact740 fact741 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact756 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic30 _ _ fact755 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact757 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact758 : T0Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact718 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact759 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic63 _ _ fact758 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact760 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1392 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact761 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1395 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact762 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1398 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact763 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1401 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact764 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1404 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact765 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1407 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact766 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1410 : Nonempty TopologyByExample.KirchSpace := condition720
  propLogic0 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact767 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact768 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact769 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact770 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic8 _ _ fact769 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact771 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact772 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact773 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic8 _ _ fact772 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact774 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact775 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact774 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact776 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact775 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact777 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact778 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact773 fact777 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact779 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic30 _ _ fact778 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact780 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic30 _ _ fact779 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact781 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact782 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact783 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic63 _ _ fact782 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact784 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic63 _ _ fact783 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact785 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact786 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact787 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic63 _ _ fact786 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact788 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic63 _ _ fact787 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact789 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact790 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact791 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic21 _ _ _ fact789 fact790 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact792 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact793 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact792 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact794 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact795 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1460 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1460
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1460
    exact (not_subsingleton X))
theorem fact796 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact794 fact795 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact797 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact793 fact796 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition798 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1465 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1465
  have h1464 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1465
    exact (inferInstance))
  exact h1464
theorem fact799 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1463 : Nonempty TopologyByExample.WarsawCircle := condition352
  have _h1466 : Nonempty (WithTopology (ℝ) ⊤) := condition798
  propLogic69 _ _ _ fact797 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact800 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic60 _ _ _ fact791 fact799 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact801 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1471 : Nonempty (WithTopology (ℝ) ⊤) := condition798
  propLogic48 _ _ _ fact794 fact358 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact802 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic63 _ _ fact801 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition803 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1476 : Nonempty TopologyByExample.WarsawCircle := condition352
  let : Nonempty TopologyByExample.WarsawCircle := h1476
  have h1477 : Nonempty (WithTopology (ℝ) ⊤) := condition798
  let : Nonempty (WithTopology (ℝ) ⊤) := h1477
  have h1475 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1475
theorem fact804 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1478 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition803
  propLogic0 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact805 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact806 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact807 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1486 : Nonempty TopologyByExample.WarsawCircle := condition352
  have _h1487 : Nonempty (WithTopology (ℝ) ⊤) := condition798
  propLogic71 _ _ _ fact377 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact808 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic30 _ _ fact807 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact809 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact810 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1494 : Nonempty TopologyByExample.WarsawCircle := condition352
  have _h1495 : Nonempty (WithTopology (ℝ) ⊤) := condition798
  propLogic71 _ _ _ fact809 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact811 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic30 _ _ fact810 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact812 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact813 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact814 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1503 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition803
  propLogic0 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact815 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1506 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition803
  propLogic0 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact816 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact817 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact818 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact819 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact820 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic9 _ _ _ fact818 fact819 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact821 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact820 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact822 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic6 _ _ _ fact817 fact821 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.OverlappingInterval)))
theorem fact823 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact824 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact825 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact824 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact826 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact825 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact827 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact826 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact828 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact829 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact830 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact831 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ _ fact828 fact830 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact832 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact825 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact833 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact834 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic8 _ _ fact833 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact835 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact836 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact835 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact837 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic8 _ _ fact836 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact838 : ¬(Finite TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact819 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact839 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact828 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact840 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact838 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OverlappingInterval)))
theorem fact841 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic16 _ _ _ fact839 fact840 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact842 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition843 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1545 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1545
theorem fact844 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1546 : Nonempty TopologyByExample.OverlappingInterval := condition843
  propLogic17 _ _ _ fact823 fact842 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact845 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact822 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact846 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact828 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact847 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact817 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact848 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic12 _ _ _ fact839 fact829 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact849 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact850 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ fact824 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact851 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact824 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact852 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact851 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact853 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact851 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact854 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact851 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact855 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact852 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact856 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact852 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact857 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic19 _ _ _ fact846 fact850 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact858 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact859 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic8 _ _ fact858 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact860 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact861 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem fact862 : T2Space TopologyByExample.Mysior :=
  propLogic8 _ _ fact858 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition863 : Nonempty TopologyByExample.Mysior := by
  have h1586 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  exact h1586
theorem fact864 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  have _h1587 : Nonempty TopologyByExample.Mysior := condition863
  propLogic37 _ _ fact862 («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.Mysior)))
theorem fact865 : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic5 _ _ fact864 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact866 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic7 _ _ _ fact861 fact865 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact867 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact866 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact868 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact869 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact868 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact870 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic30 _ _ fact869 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.Mysior)))
theorem fact871 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact872 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact871 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact873 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact872 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact874 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact873 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact875 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact874 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact876 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact877 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic8 _ _ fact876 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact878 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic33 _ _ _ fact877 fact871 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact879 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact878 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact880 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact879 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact881 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact882 : ¬(CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact881 («conditional_rule.pathless-cone-completely-regular-reflection» (X := (TopologyByExample.Mysior)))
theorem fact883 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic3 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem fact884 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact869 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact885 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact884 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact886 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic8 _ _ fact858 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact887 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic77 _ _ fact886 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact888 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic3 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem fact889 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic2 _ _ fact868 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact890 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ _ fact859 fact889 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact891 : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact890 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.Mysior)))
theorem fact892 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic5 _ _ fact891 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact893 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact892 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact894 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact871 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact895 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact871 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact896 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic30 _ _ fact895 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact897 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact898 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic78 _ _ fact897 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact899 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact900 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic77 _ _ fact899 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact901 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact902 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic77 _ _ fact901 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem fact903 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ _ fact883 fact885 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact904 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic12 _ _ _ fact902 fact903 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact905 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic5 _ _ fact898 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact906 : T0Space TopologyByExample.Mysior :=
  propLogic8 _ _ fact901 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact907 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic77 _ _ fact906 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem fact908 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem fact909 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic5 _ _ fact903 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact910 : T25Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact911 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic77 _ _ fact910 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact912 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic5 _ _ fact882 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact913 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic31 _ _ _ fact116 fact494 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact914 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic26 _ _ _ fact484 fact143 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact915 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic96 _ _ _ _ fact405 fact913 fact914 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact916 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1675 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1676 : Nonempty TopologyByExample.LongLine := condition108
  propLogic72 _ _ _ fact110 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact917 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1679 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1680 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact392 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact918 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact919 : RegularSpace TopologyByExample.LongLine :=
  propLogic21 _ _ _ fact116 fact918 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact920 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic21 _ _ _ fact919 fact918 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact921 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact396 fact920 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact922 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact397 fact495 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact923 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic97 _ _ _ _ _ fact388 fact499 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact924 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1693 : Nonempty TopologyByExample.LongLine := condition108
  propLogic45 _ _ fact401 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact925 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1696 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1697 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact404 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact926 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1700 : Nontrivial TopologyByExample.LongLine := condition118
  propLogic98 _ _ _ _ fact913 fact140 fact389 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact927 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact408 fact485 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact928 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact407 fact484 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact929 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1707 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1708 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact411 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact930 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ fact388 fact414 fact415 fact514 fact498 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact931 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1713 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic45 _ _ fact517 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact932 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact409 fact494 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact933 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1718 : Nonempty (WithTopology Bool ⊤) := condition660
  propLogic45 _ _ fact141 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact934 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact414 fact919 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact935 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1723 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1724 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact391 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact936 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact937 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic33 _ _ _ fact920 fact936 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact938 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1731 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1732 : Nonempty TopologyByExample.LongLine := condition108
  propLogic72 _ _ _ fact937 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact939 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1735 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1736 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact390 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact940 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1739 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1740 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact416 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact941 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1743 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1744 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact410 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact942 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1747 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1748 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact417 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact943 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1751 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1752 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact418 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact944 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1755 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1756 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact419 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact945 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1759 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1760 : Nonempty TopologyByExample.LongLine := condition108
  propLogic73 _ _ _ fact420 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact946 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic19 _ _ _ fact495 fact936 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact947 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1765 : Nonempty (WithTopology Bool ⊤) := condition660
  have _h1766 : Nonempty TopologyByExample.LongLine := condition108
  propLogic72 _ _ _ fact946 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact948 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact949 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact948 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact950 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact951 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact950 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact952 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic12 _ _ _ fact949 fact951 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact953 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact954 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact955 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact956 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact957 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact956 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact958 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact957 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact959 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact958 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact960 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact961 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic58 _ _ _ fact960 fact953 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact962 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact961 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact963 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact957 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact964 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact949 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact965 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact966 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact965 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact967 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact958 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact968 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact969 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact968 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact970 : T25Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact969 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact971 : T2Space TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact970 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact972 : T1Space TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact971 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition973 : Nonempty TopologyByExample.RadialPlane := by
  have h1805 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h1805
theorem fact974 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h1806 : Nonempty TopologyByExample.RadialPlane := condition973
  propLogic8 _ _ fact972 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact975 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact952 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact976 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact977 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact978 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact977 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact979 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact980 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact981 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic13 _ _ _ fact949 fact951 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact982 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact952 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact983 : T0Space TopologyByExample.RadialPlane :=
  propLogic8 _ _ fact972 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact984 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic19 _ _ _ fact964 fact967 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact985 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic26 _ _ _ fact977 fact967 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact986 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact984 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact987 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact963 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact988 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact989 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact990 : TopologyByExample.ArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic31 _ _ _ fact988 fact989 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact991 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact992 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic8 _ _ fact989 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact993 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact994 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact995 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact994 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact996 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic8 _ _ fact988 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact997 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic8 _ _ fact996 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact998 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RealsContinuumPower :=
  propLogic17 _ _ _ fact991 fact997 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition999 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h1845 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h1845
theorem fact1000 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h1846 : Nonempty TopologyByExample.RealsContinuumPower := condition999
  propLogic8 _ _ fact996 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1001 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1002 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic31 _ _ _ fact988 fact1001 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1003 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic8 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1004 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact991 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1005 : ¬(Subsingleton TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact995 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1006 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic23 _ _ _ fact997 fact1004 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1007 : T0Space Prop := inferInstance
theorem fact1008 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1009 : ¬(T2Space Prop) :=
  propLogic5 _ _ fact1008 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1010 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic16 _ _ _ fact1007 fact1009 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
theorem fact1011 : Finite Prop := inferInstance
theorem fact1012 : TopologyByExample.ScatteredSpace Prop :=
  propLogic17 _ _ _ fact1011 fact1007 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1013 : Nonempty Prop := by
  have h1866 : Nonempty Prop := inferInstance
  exact h1866
theorem fact1014 : ¬(Subsingleton Prop) :=
  have _h1867 : Nonempty Prop := condition1013
  propLogic5 _ _ fact1010 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
theorem fact1015 : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogic12 _ _ _ fact1012 fact1014 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem fact1016 : CompactSpace Prop :=
  propLogic8 _ _ fact1011 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1017 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic2 _ _ fact1009 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1018 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogic2 _ _ fact1017 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact1019 : CompletelyNormalSpace Prop := inferInstance
theorem fact1020 : ¬(R0Space Prop) :=
  propLogic12 _ _ _ fact1007 fact1008 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1021 : ¬(RegularSpace Prop) :=
  propLogic5 _ _ fact1020 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1022 : ¬(CompletelyRegularSpace Prop) :=
  propLogic2 _ _ fact1021 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1023 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1024 : PreconnectedSpace Prop :=
  propLogic8 _ _ fact1023 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1025 : NormalSpace Prop :=
  propLogic4 _ _ fact1019 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1026 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem fact1027 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1028 : LocallyConnectedSpace Prop :=
  propLogic8 _ _ fact1027 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1029 : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic100 _ _ _ _ _ fact1007 fact1025 fact1026 fact1028 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact1030 : ¬(DiscreteTopology Prop) :=
  propLogic2 _ _ fact1017 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact1031 : ¬(T25Space Prop) :=
  propLogic5 _ _ fact1009 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1032 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogic2 _ _ fact1031 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
theorem fact1033 : TopologyByExample.HasClosedPoint Prop :=
  have _h1897 : Nonempty Prop := condition1013
  propLogic17 _ _ _ fact1016 fact1007 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem fact1034 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem fact1035 : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic11 _ _ _ fact1012 fact1030 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem fact1036 : ParacompactSpace Prop :=
  propLogic4 _ _ fact1016 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem fact1037 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic2 _ _ fact1020 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1038 : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic4 _ _ fact1034 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem fact1039 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic5 _ _ fact1008 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1040 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogic5 _ _ fact1008 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem fact1041 : ¬(TotallySeparatedSpace Prop) :=
  propLogic5 _ _ fact1009 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1042 : TopologyByExample.UltraconnectedSpace Prop :=
  propLogic20 _ _ _ fact1025 fact1038 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact1043 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic33 _ _ _ fact1007 fact1041 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1044 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1045 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic8 _ _ fact1044 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1046 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact1045 fact491 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1047 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact1048 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic8 _ _ fact1047 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1049 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact1048 fact920 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1050 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic8 _ _ fact794 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1051 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1052 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact1051 fact795 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1053 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1052 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1054 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact792 fact140 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1055 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic8 _ _ fact793 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1056 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact1055 fact485 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1057 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact793 fact484 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1058 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1059 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic8 _ _ fact1058 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1060 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact1059 fact514 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1061 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1062 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic74 _ _ _ fact1061 fact919 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1063 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic19 _ _ _ fact794 fact795 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1064 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1063 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1065 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact1063 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact1066 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1065 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1067 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic19 _ _ _ fact1050 fact795 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1068 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1067 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1069 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact1067 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact1070 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1069 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1071 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1072 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1071 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1073 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1074 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1075 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic5 _ _ fact1074 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1076 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1075 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1077 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1078 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1079 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic8 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1080 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1081 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1080 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1082 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic5 _ _ fact1074 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1083 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact1084 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact1085 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact1086 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact1087 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact1086 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact1088 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic6 _ _ _ fact1085 fact1087 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact1089 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1090 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1091 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact1092 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic21 _ _ _ fact1090 fact1091 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact1093 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1094 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h1994 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h1993 : CompletelyNormalSpace unitInterval := propLogic8 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact1093 h1994
    exact h1993
theorem fact1095 : RegularSpace unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact1096 : CompletelyRegularSpace unitInterval :=
  propLogic21 _ _ _ fact1095 fact1091 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact1097 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact1098 : PreconnectedSpace unitInterval :=
  propLogic8 _ _ fact1097 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact1099 : CountablyCompactSpace unitInterval :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact1100 : PerfectlyNormalSpace unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact1101 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic8 _ _ fact1100 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
theorem fact1102 : TopologyByExample.CountablyMetacompactSpace unitInterval :=
  propLogic8 _ _ fact1101 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (unitInterval)))
theorem fact1103 : FirstCountableTopology unitInterval :=
  propLogic8 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1104 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact1105 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic8 _ _ fact1104 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact1106 : T2Space unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1107 : T1Space unitInterval :=
  propLogic8 _ _ fact1106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1108 : Nonempty unitInterval := by
  have h2020 : Nonempty unitInterval := inferInstance
  exact h2020
theorem fact1109 : TopologyByExample.HasClosedPoint unitInterval :=
  have _h2021 : Nonempty unitInterval := condition1108
  propLogic8 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (unitInterval)))
theorem fact1110 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic5 _ _ fact1088 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem fact1111 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact1085 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact1112 : LocallyConnectedSpace unitInterval :=
  propLogic8 _ _ fact1111 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact1113 : NormalSpace unitInterval :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact1114 : ParacompactSpace unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (unitInterval)))
theorem fact1115 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact1084 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact1116 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact1117 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic32 _ _ _ fact1085 fact1087 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact1118 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact1119 : SecondCountableTopology unitInterval :=
  propLogic17 _ _ _ fact1099 fact1118 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact1120 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact1083 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact1121 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) :=
  propLogic22 _ _ _ fact1105 fact1120 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (unitInterval)))
theorem fact1122 : T0Space unitInterval :=
  propLogic8 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact1123 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact1116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact1124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic26 _ _ _ fact1111 fact1087 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact1125 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact1123 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact1126 : T25Space unitInterval :=
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact1127 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic33 _ _ _ fact1122 fact1125 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact1128 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic3 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1129 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic101 _ _ _ _ _ fact459 fact1128 fact427 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1130 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact358 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1131 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic102 _ _ _ _ _ fact459 fact1128 fact437 fact1130 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1132 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact362 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1133 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic102 _ _ _ _ _ fact459 fact1128 fact439 fact1132 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1134 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact353 fact365 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1135 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic102 _ _ _ _ _ fact459 fact1128 fact445 fact1134 («conditional_rule.wedge-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1136 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic101 _ _ _ _ _ fact459 fact1128 fact458 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1137 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic3 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1138 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact461 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1139 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic47 _ _ _ fact353 fact377 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1140 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic104 _ _ _ _ _ fact459 fact1128 fact1139 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1141 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact432 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1142 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact379 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1143 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact459 fact1128 fact467 fact1142 («conditional_rule.wedge-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1144 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1145 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact1144 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1146 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact459 fact1128 fact455 fact1145 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1147 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact353 fact360 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1148 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact459 fact1128 fact471 fact1147 («conditional_rule.wedge-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1149 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact472 («conditional_rule.wedge-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1150 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact475 («conditional_rule.wedge-t1» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1151 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact456 («conditional_rule.wedge-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1152 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic103 _ _ _ _ _ fact459 fact1128 fact457 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
