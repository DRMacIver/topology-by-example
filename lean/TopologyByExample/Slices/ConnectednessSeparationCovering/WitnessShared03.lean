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
public import TopologyByExample.Spaces.AppertSpace
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
import TopologyByExample.Theorems.UpperMetacompactness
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
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact6 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact7 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact15 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h24 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : R0Space TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic19 _ _ _ fact8 fact19 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ _ fact10 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic19 _ _ _ fact9 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ _ fact10 fact19 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact35 : T2Space TopologyByExample.Appert :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact36 : T1Space TopologyByExample.Appert :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact37 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact38 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact39 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic13 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact40 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact41 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact42 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic47 _ _ _ _ fact41 fact36 fact38 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact43 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact44 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic6 _ _ _ fact41 fact36 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact45 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic7 _ _ _ fact44 fact38 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact46 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact47 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact48 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact49 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact50 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact51 : Countable TopologyByExample.Appert := inferInstance
theorem fact52 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact53 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact54 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic48 _ _ _ _ _ fact50 fact35 fact52 fact53 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact55 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact56 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic13 _ _ _ fact53 fact38 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact57 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic5 _ _ _ fact52 fact35 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact59 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic49 _ _ _ _ fact51 fact36 fact50 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact60 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact61 : ¬(Finite TopologyByExample.Appert) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact62 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact63 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact64 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact65 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic22 _ _ _ fact64 fact38 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact66 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic22 _ _ _ fact53 fact38 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact67 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact68 : ParacompactSpace TopologyByExample.Appert :=
  propLogic21 _ _ _ fact63 fact60 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact69 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact70 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact71 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact72 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact73 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact74 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h130 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h130
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h130
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact75 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact76 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h133 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h133
  have h134 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h133
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h134
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h133
    let h_infinite := h134
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact77 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact79 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact80 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact81 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact82 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact83 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact84 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact85 : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact86 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic41 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact87 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h154 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h154
  have h155 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h154
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h155
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h154
    let h_infinite := h155
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact88 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact89 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact90 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact91 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact82 fact90 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact92 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact93 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact92 fact86 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact94 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact81 fact75 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact95 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact96 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact77 fact88 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact97 : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact98 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ _ fact83 fact74 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact99 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact100 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact101 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact92 fact89 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact102 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact103 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact81 fact90 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact104 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact90 fact99 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact105 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
theorem fact106 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h190 : Nonempty TopologyByExample.Gao.Space := inferInstance
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact107 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact108 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact109 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact110 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact111 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact112 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact113 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact114 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact115 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact116 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact117 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ _ fact112 fact116 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact118 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact119 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact120 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact121 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact122 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact123 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact124 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact125 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact126 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact127 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact128 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact118 fact127 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact129 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact130 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact131 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact132 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact131 fact130 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact133 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact134 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact135 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact136 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact137 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact138 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact139 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic22 _ _ _ fact138 fact109 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact140 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact141 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact142 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact124 fact130 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact143 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact113 fact126 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic19 _ _ _ fact122 fact127 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact146 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact147 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact148 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact149 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact150 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact151 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact152 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact153 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact154 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact155 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact156 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic16 _ _ _ fact155 fact149 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact157 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic13 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact158 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic15 _ _ _ fact152 fact157 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact159 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact160 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact161 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact162 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ _ fact161 fact150 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact163 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact160 fact162 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact164 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact165 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact155 fact164 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact166 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact167 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact168 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic25 _ _ _ fact161 fact149 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact169 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h287 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact170 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact160 fact150 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact171 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact172 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact173 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact174 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic22 _ _ _ fact152 fact165 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact175 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact176 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact161 fact149 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact177 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact153 fact176 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact178 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic21 _ _ _ fact154 fact152 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact179 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact180 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact181 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic19 _ _ _ fact154 fact180 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact182 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact183 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact184 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact185 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact186 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact187 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact188 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact189 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem fact190 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h323 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact191 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact190 fact184 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact192 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact188 fact191 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact193 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact194 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact195 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic25 _ _ _ fact182 fact194 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact196 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ _ fact188 fact195 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact197 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact198 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact199 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact200 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact201 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact202 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact203 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact202 fact199 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact204 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact189 fact203 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact205 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact207 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact208 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact209 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact208 fact200 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact210 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic9 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact211 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact189 fact210 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact212 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact213 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic19 _ _ _ fact208 fact212 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact214 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact215 : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem fact216 : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic41 _ _ fact215 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
theorem fact217 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact218 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact219 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact220 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h372 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h372
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h372
    exact (not_subsingleton X))
theorem fact221 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact222 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact223 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology (ℝ) ⊤)))
theorem fact224 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact225 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact226 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact227 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact228 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact229 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact230 : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact231 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact218 fact220 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact232 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact233 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact232 fact220 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact234 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact235 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact236 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact237 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact238 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact239 : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact240 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact241 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact242 : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic11 _ _ _ fact214 fact220 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact243 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact244 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact218 fact220 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact245 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact246 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact228 fact231 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic10 _ _ _ fact235 fact231 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact248 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact249 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact250 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact251 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact252 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact253 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact254 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact255 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact256 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact257 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ _ fact254 fact256 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact258 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact259 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact260 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact261 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact262 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact263 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact264 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact265 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic22 _ _ _ fact254 fact252 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact266 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact267 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact268 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact269 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact270 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact271 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact273 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact274 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact275 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact277 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact278 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact279 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact280 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact281 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact282 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact279 fact281 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact283 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact284 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact285 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact286 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact287 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact288 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact289 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact290 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact291 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact289 fact290 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact292 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact286 fact291 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact293 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact294 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact295 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact296 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact297 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact289 fact281 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact298 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact296 fact297 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact299 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact300 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact301 : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact287 fact281 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact302 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact303 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact304 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact305 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact306 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact279 fact301 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact307 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact308 : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact309 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact287 fact307 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact310 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact311 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact305 fact291 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact312 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ _ fact287 fact281 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact313 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact279 fact312 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic10 _ _ _ fact307 fact301 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact315 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact316 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact317 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ _ fact287 fact304 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact318 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact319 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h531 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h530 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact318 h531
    exact h530
theorem fact320 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact321 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic27 _ _ _ fact319 fact320 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact322 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact323 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact324 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact325 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact326 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h538 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h537 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact318 h538
    exact h537
theorem fact327 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact328 : RegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact319 fact327 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact329 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact328 fact327 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact330 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact331 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact332 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact333 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact334 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact335 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact336 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact337 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact338 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact339 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact329 fact338 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact340 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h562 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact341 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact342 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact343 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact344 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact345 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact346 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact332 fact322 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact347 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic15 _ _ _ fact342 fact335 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact348 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic19 _ _ _ fact329 fact341 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact349 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact350 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact343 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact352 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact353 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact340 fact322 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact354 : T25Space TopologyByExample.LongLine :=
  propLogic21 _ _ _ fact338 fact328 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact355 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact330 fact341 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact356 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact357 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact358 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h593 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h592 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact357 h593
    exact h592
theorem fact359 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact360 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact361 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact362 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact363 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact364 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact365 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact366 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact367 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic15 _ _ _ fact365 fact363 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact368 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h609 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h608 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact357 h609
    exact h608
theorem fact369 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact370 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact371 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact360 fact363 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact372 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact366 fact363 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact373 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact374 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact375 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact360 fact364 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact376 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact377 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact378 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact379 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact378 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact380 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact381 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact382 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact383 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact384 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact385 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact386 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact387 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic8 _ _ _ fact386 fact381 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact388 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact389 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact390 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact391 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact392 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact393 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact394 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact395 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact396 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact397 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact398 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact399 : NormalSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact400 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact401 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact402 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic15 _ _ _ fact396 fact392 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact403 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic10 _ _ _ fact395 fact380 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact404 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ _ fact399 fact403 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact405 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact406 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact407 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact408 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic19 _ _ _ fact386 fact407 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact409 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact410 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact411 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact412 : ∀ S : Set (Set TopologyByExample.OverlappingInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OverlappingInterval)))
theorem fact413 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact414 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic15 _ _ _ fact412 fact413 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.OverlappingInterval)) (h1 := h1))
theorem fact415 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic13 _ _ _ fact410 fact414 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.OverlappingInterval)))
theorem fact416 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact417 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact418 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact419 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact420 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact421 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact422 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact423 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ _ fact411 fact422 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact424 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact425 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact426 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic3 _ _ fact425 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact427 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact428 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact429 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact430 : ¬(Finite TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact431 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact432 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OverlappingInterval)))
theorem fact433 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic16 _ _ _ fact431 fact432 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact434 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
theorem fact435 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h709 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  propLogic6 _ _ _ fact416 fact434 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact436 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact437 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact438 : HereditarilyLindelofSpace TopologyByExample.OverlappingInterval :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.OverlappingInterval)))
theorem fact439 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact440 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact441 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic8 _ _ _ fact431 fact421 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact442 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact443 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact417 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact444 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic15 _ _ _ fact438 fact413 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact445 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact446 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact447 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact449 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact450 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact451 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic9 _ _ _ fact439 fact443 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact452 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact453 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact454 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact455 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact456 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ fact454 fact455 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact457 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact458 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact459 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact460 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ fact459 fact455 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact461 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact462 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact463 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact464 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact465 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact466 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact467 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact468 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact469 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact470 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h766 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic3 _ _ fact469 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact471 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact472 : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact473 : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact474 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h775 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h774 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic25 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact461 fact464 h775
  exact h774
theorem fact475 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact476 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact477 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ _ fact453 fact476 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact478 : ParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact479 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact480 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ _ fact468 fact479 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact481 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact461 fact465 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact482 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact469 fact481 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact483 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact484 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ _ fact460 fact473 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact485 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact486 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact487 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact467 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact488 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic50 _ _ _ _ _ fact453 fact476 fact454 fact474 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact489 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h804 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h804
  have h805 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h804
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h805
  have h806 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h806
  have h807 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h807
  have h808 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h804
    let h_nonempty := h805
    let h_no_bot := h806
    let h_countable := h807
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h804
    let h_nonempty := h805
    let h_no_bot := h806
    let h_countable := h807
    let h_countable_coinitial := h808
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact490 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact491 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact492 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact493 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact494 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact495 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h820 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h820
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h820
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact496 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic13 _ _ _ fact494 fact495 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact497 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ _ fact493 fact496 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact498 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact499 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact500 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact501 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact502 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h831 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h831
  have h832 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h831
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h832
  have h833 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h833
  have h834 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h834
  have h835 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h831
    let h_nonempty := h832
    let h_no_bot := h833
    let h_countable := h834
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h831
    let h_nonempty := h832
    let h_no_bot := h833
    let h_countable := h834
    let h_countable_coinitial := h835
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact503 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact504 : ¬(TopologyByExample.FullyT4Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact505 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact506 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact507 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact508 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact509 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact510 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact511 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h853 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h853
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h853
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact512 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact513 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ _ fact507 fact510 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact514 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact515 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact516 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact517 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic22 _ _ _ fact514 fact516 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact518 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact519 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact520 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact521 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact522 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact523 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact524 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact514 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact525 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact526 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic5 _ _ _ fact523 fact525 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact527 : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact528 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact529 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact530 : ¬(DiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact531 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact532 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic6 _ _ _ fact526 fact531 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact533 : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h887 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact534 : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact535 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7 _ _ _ fact524 fact529 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact536 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact537 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ _ fact536 fact530 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact538 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact539 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact540 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact528 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact541 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic15 _ _ _ fact523 fact535 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact542 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact526 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact543 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic9 _ _ _ fact527 fact530 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact544 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic8 _ _ _ fact524 fact543 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact545 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic10 _ _ _ fact525 fact534 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact546 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ _ fact523 fact545 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact547 : ¬(TotallySeparatedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact548 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact549 : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic9 _ _ _ fact539 fact520 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact550 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact551 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact552 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact553 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact554 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact555 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact554 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact556 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact557 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact558 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact559 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact560 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact559 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact561 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact562 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact563 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact564 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact565 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact564 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact566 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic25 _ _ _ fact562 fact565 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact567 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact568 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact569 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact570 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact571 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact572 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact573 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact574 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ fact572 fact573 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact575 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact576 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact575 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact577 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact578 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact579 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact580 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact581 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact580 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact582 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact583 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact584 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h968 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact585 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact586 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact587 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact588 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact589 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ _ fact567 fact582 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact590 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact591 : R0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact572 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.WarsawCircle)))
theorem fact592 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact562 fact565 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact593 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic19 _ _ _ fact574 fact587 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact594 : T0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact595 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact576 fact564 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact596 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic19 _ _ _ fact575 fact565 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact597 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact598 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact591 fact587 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact599 : T25Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact600 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact576 fact587 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
