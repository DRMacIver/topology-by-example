/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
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
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 00).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact3 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact4 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact9 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact12 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact14 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact15 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h18 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ _ fact3 fact23 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact28 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ fact7 fact12 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ _ fact28 fact24 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ fact7 fact17 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact34 : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact35 : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact37 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact38 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact39 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact40 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact41 : Countable TopologyByExample.Appert := inferInstance
theorem fact42 : Cardinal.mk TopologyByExample.Appert < Cardinal.continuum :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem fact43 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ _ fact40 fact35 fact37 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact44 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact45 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact46 : NormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact47 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact48 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact49 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic10 _ _ _ _ _ fact46 fact34 fact47 fact48 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact50 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact51 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact48 fact37 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact52 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact53 : ∀ S : Set (Set TopologyByExample.Appert), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Appert)))
theorem fact54 : LindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact55 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact54 fact44 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact56 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic12 _ _ _ _ fact41 fact35 fact46 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact57 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact58 : ¬(Finite TopologyByExample.Appert) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact59 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact60 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact59 fact37 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact61 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact62 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic13 _ _ fact59 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem fact63 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic14 _ _ _ fact48 fact37 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact64 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact65 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact66 : RegularSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact67 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact68 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact69 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic15 _ _ _ fact58 fact62 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem fact70 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact71 : T0Space TopologyByExample.Appert :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact72 : T25Space TopologyByExample.Appert :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact73 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact74 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact75 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact76 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact77 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact78 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact77 fact78 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact80 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact81 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact76 fact80 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact82 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact83 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact84 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact85 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic18 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact86 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact87 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact88 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact89 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact90 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact91 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact92 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic19 _ _ _ fact90 fact89 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact93 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact94 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact95 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact96 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h157 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact97 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact98 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact99 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact100 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact101 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact102 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact87 fact79 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact103 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact75 fact78 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact105 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact91 fact95 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact106 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact75 fact98 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact107 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact108 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact87 fact92 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact109 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact110 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact111 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact112 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact87 fact98 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact114 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact115 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact116 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact117 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact118 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact119 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact120 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact121 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact122 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic21 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact123 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic22 _ _ _ _ _ fact117 fact116 fact118 fact122 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact124 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact125 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact126 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact127 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact128 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ _ fact117 fact127 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact129 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact130 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact118 fact129 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact131 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact132 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact133 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic11 _ _ _ fact132 fact124 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact134 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact135 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic14 _ _ _ fact118 fact129 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact136 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact137 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic11 _ _ _ fact136 fact129 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact138 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact139 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact140 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact141 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic19 _ _ _ fact114 fact124 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact142 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact120 fact139 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact143 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic23 _ _ _ _ fact116 fact118 fact122 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact144 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact145 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact146 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic8 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact147 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact148 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact149 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact150 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact151 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact152 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact149 fact151 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact153 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact154 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact155 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact156 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact157 : ¬(DiscreteTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact158 : T0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact159 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ _ fact152 fact158 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
theorem fact160 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h268 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact161 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact162 : ¬(IndiscreteTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact163 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact164 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact165 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact166 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact167 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact168 : TopologyByExample.RealcompactSpace TopologyByExample.CountableBouquet :=
  propLogic12 _ _ _ _ fact152 fact158 fact164 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact169 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact170 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact171 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact172 : T2Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CountableBouquet)))
theorem fact173 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic6 _ _ _ fact154 fact157 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CountableBouquet)))
theorem fact174 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact175 : T25Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact176 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic24 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact177 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic6 _ _ _ fact154 fact162 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CountableBouquet)))
theorem fact178 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact179 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact180 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact181 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact182 : T25Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact183 : T2Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact184 : T1Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedRadius)))
theorem fact185 : R0Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact186 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact187 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact188 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact189 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic14 _ _ _ fact185 fact188 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact190 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact191 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact192 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact193 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact194 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact195 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact196 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact197 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ _ fact195 fact196 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact198 : ¬(DiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedRadius)))
theorem fact199 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
theorem fact200 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h327 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact201 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact202 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact203 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic25 _ _ _ fact195 fact202 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact204 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact205 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact206 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact207 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact208 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact209 : T0Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact210 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact192 fact198 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact211 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact212 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact203 fact178 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact213 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact192 fact201 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact214 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
theorem fact215 : ¬(CountablyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact216 : ¬(CompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact217 : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
theorem fact218 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
theorem fact219 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact220 : T25Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact221 : T2Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact222 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic5 _ _ _ fact217 fact221 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact223 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact224 : ¬(NormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic21 _ _ _ fact223 fact214 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact225 : ¬(CompletelyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact226 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
theorem fact227 : LindelofSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact228 : ¬(ParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact229 : ¬(RegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic21 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact230 : ¬(CompletelyRegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact231 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
theorem fact232 : FirstCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact233 : T1Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact234 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedSequenceOfIntervals :=
  have _h382 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := inferInstance
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact235 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
theorem fact236 : ¬(IndiscreteTopology TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact237 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
theorem fact238 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact239 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact240 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact241 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact242 : ¬(SeqCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact243 : T0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
theorem fact245 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact246 : ¬(TotallySeparatedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact247 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic19 _ _ _ fact221 fact229 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact248 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic6 _ _ _ fact231 fact236 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact249 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact250 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h407 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h406 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact249 h407
    exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact251 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h410 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h409 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact249 h410
    exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h411 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h408 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic1 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact251 h411
    exact h408
theorem fact253 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact254 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact255 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact250 fact254 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact256 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact257 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact258 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact259 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact260 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact261 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic8 _ _ _ fact257 fact260 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact262 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact263 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact264 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact265 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h427 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h426 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic12 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact250 fact251 fact263 h427
    exact h426
theorem fact266 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact267 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact268 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact267 fact262 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact269 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact270 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact269 fact262 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact271 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact250 fact254 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact272 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact273 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic26 _ _ _ _ _ fact265 fact258 fact271 fact272 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact274 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact275 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ _ fact254 fact274 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact276 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h449 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h448 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic7 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact251 fact259 h449
    exact h448
theorem fact277 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact278 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact279 : T25Space TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact280 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic27 _ _ _ _ fact254 fact267 fact274 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact282 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact283 : Finite Bool :=
  have h462 : Finite Bool := inferInstance
  let : Finite Bool := h462
  (by
    let X := Bool
    let h_finite := h462
    exact (inferInstance))
theorem fact284 : CompactSpace Bool :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact285 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact286 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact287 : PerfectlyNormalSpace Bool :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact288 : CompletelyNormalSpace Bool :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact289 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact290 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact291 : ¬(Subsingleton Bool) :=
  have h477 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h477
  (by
    let X := Bool
    let h_nontrivial := h477
    exact (not_subsingleton X))
theorem fact292 : ¬(PreconnectedSpace Bool) :=
  propLogic18 _ _ _ fact285 fact291 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact293 : Countable Bool :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact294 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact295 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact296 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact297 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact298 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact299 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact300 : T0Space Bool :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact301 : TopologyByExample.HasClosedPoint Bool :=
  have h495 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h495
  have _h494 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h495
    exact (inferInstance))
  propLogic0 _ _ _ fact284 fact300 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact302 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact303 : LindelofSpace Bool :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact304 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact305 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact306 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact307 : NormalSpace Bool :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact309 : RegularSpace Bool :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact310 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact311 : SeqCompactSpace Bool :=
  propLogic28 _ _ _ fact284 fact293 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact312 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact313 : T2Space Bool :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact314 : T1Space Bool :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact315 : TotallyDisconnectedSpace Bool :=
  propLogic29 _ _ _ _ fact295 fact302 fact284 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-not-compact» (X := (Bool)) (h3 := h3))
theorem fact316 : TotallySeparatedSpace Bool :=
  propLogic30 _ _ _ fact289 fact300 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact317 : T25Space Bool :=
  propLogic7 _ _ _ fact300 fact309 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Bool)))
theorem fact318 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact319 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact320 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact321 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact322 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact323 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact324 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact325 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact326 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact327 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact328 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact329 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact319 fact321 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact330 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact331 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact330 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact332 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact333 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact334 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact335 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact336 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact337 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact338 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact339 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact328 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact341 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact342 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact343 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic31 _ _ _ fact342 fact322 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact344 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact345 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact346 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact347 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact348 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact349 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact350 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact351 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact335 fact322 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact352 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact353 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h582 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h582
  (by
    let X := ℝ
    let h_uncountable := h582
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact354 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact355 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h587 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h587
  (by
    let X := ℝ
    let h_uncountable := h587
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact356 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact357 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact356 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact358 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact359 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact353 fact355 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact360 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact361 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic31 _ _ _ fact358 fact360 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact362 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact363 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact364 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact365 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic11 _ _ _ fact358 fact357 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact366 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact367 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact368 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact369 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact370 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic28 _ _ _ fact367 fact369 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact371 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic32 _ _ _ _ fact370 fact353 fact362 (fun _ _ _ ↦ «conditional_rule.t1-first-countable-almost-discrete-implies-completely-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact372 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact373 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic19 _ _ _ fact358 fact372 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact374 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic31 _ _ _ fact368 fact356 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact375 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic7 _ _ _ fact369 fact366 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact376 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact377 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic30 _ _ _ fact363 fact369 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact378 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact379 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact358 fact356 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact380 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact381 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact382 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact383 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact384 : TopologyByExample.RealcompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact381 fact383 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Helly.Space)))
theorem fact385 : CompletelyRegularSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact386 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact387 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact388 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact389 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact390 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact391 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact392 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact393 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact394 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic19 _ _ _ fact391 fact389 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact395 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact396 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact397 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact398 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h655 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact399 : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact400 : LindelofSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact399 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Helly.Space)))
theorem fact401 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact402 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact403 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact404 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact405 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact406 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact381 fact383 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact407 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact408 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ _ fact383 fact407 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact409 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact410 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact411 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact410 fact392 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact412 : T0Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact413 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ fact387 fact394 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact414 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact415 : T25Space TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact412 fact408 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact416 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ fact403 fact404 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact417 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact418 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact420 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact421 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact422 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact423 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact424 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact425 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact426 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic11 _ _ _ fact425 fact418 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact427 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact428 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact429 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
theorem fact430 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h710 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact431 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact432 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact433 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact434 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact435 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact436 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic5 _ _ _ fact435 fact428 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact437 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic7 _ _ _ fact420 fact425 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact438 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic19 _ _ _ fact420 fact418 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact439 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact440 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact441 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact442 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact443 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ _ fact423 fact432 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact444 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact445 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact446 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact447 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic18 _ _ _ fact444 fact446 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact448 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact449 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact450 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact451 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact452 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact453 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact454 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact455 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact456 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact457 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact458 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact459 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h747 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic0 _ _ _ fact448 fact458 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact460 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact461 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact462 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact461 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact463 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact464 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact465 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact466 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic28 _ _ _ fact444 fact457 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact467 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact468 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ _ fact448 fact453 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact469 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact470 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic33 _ _ _ _ fact444 fact464 fact465 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact471 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact472 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic14 _ _ _ fact471 fact451 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact473 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact470 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact474 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact475 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact476 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact477 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact478 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact479 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact480 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact481 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic17 _ _ _ fact477 fact480 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact482 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact483 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h788 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h787 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic1 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact482 h788
    exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact484 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h792 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h791 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact482 h792
    exact h791
theorem fact485 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact486 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact484 fact485 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact487 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact486 fact485 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact488 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact484 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact489 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic28 _ _ _ fact477 fact488 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact490 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact491 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact492 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact493 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact489 fact492 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact494 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact495 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact496 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact495 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact497 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact496 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact498 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact499 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h810 : Nonempty TopologyByExample.OmegaOne := inferInstance
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact500 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic24 _ _ _ fact496 fact478 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact501 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ _ fact477 fact492 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact502 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ _ fact489 fact492 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact503 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact484 fact501 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact504 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact505 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact484 fact481 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact506 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact494 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact507 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact508 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h829 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h828 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact482 fact496 h829
    exact h828
theorem fact509 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact510 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact511 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic27 _ _ _ _ fact484 fact489 fact485 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact512 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ fact511 fact510 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact513 : T25Space TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact510 fact486 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact514 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact515 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact516 : CompactSpace Unit :=
  propLogic25 _ _ _ fact514 fact515 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact517 : Subsingleton Unit := inferInstance
theorem fact518 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact519 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact518 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact520 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact521 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact522 : DiscreteTopology Unit :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact523 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact524 : Finite Unit :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact525 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact526 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact525 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact527 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact528 : TopologyByExample.PunctiformSpace Unit :=
  propLogic34 _ _ _ fact515 fact527 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact529 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic2 _ _ fact528 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact530 : T1Space Unit :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact531 : TopologyByExample.HasClosedPoint Unit :=
  have _h867 : Nonempty Unit := inferInstance
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact532 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact533 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact518 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (Unit)))
theorem fact534 : TopologyByExample.UltraconnectedSpace Unit :=
  propLogic2 _ _ fact518 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (Unit)))
theorem fact535 : NormalSpace Unit :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (Unit)))
theorem fact536 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact518 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact537 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact538 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact539 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact540 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact541 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h884 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h883 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact540 h884
    exact h883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact542 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h888 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h887 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact540 h888
    exact h887
theorem fact543 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact544 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ _ fact542 fact543 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact545 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ _ fact544 fact543 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact546 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact547 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact546 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact548 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact549 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact550 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact551 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact552 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact553 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact554 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h898 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact555 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact556 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact557 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact558 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact549 fact557 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact559 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact560 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact561 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact560 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact562 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact563 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact564 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact565 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact566 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact567 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact558 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact568 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact569 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact547 fact551 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact570 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact571 : T25Space TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact568 fact544 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact572 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact547 fact556 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact573 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact574 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact575 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact576 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact577 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ _ fact574 fact576 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact578 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact579 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact580 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact581 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact582 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact583 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic21 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact584 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact585 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact586 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact585 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact587 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact588 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact589 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact590 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact573 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact591 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact592 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h955 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic0 _ _ _ fact578 fact591 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact593 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact594 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact585 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact595 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact573 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact596 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact597 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact598 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic28 _ _ _ fact597 fact586 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact599 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact600 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic28 _ _ _ fact580 fact590 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact601 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact602 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic28 _ _ _ fact578 fact580 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact603 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact604 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic33 _ _ _ _ fact580 fact597 fact582 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact605 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact585 fact576 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact606 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact605 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact607 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact608 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact594 fact582 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact609 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact610 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact611 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic35 _ _ _ fact610 fact609 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact612 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact613 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact614 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact615 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact616 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic27 _ _ _ _ fact612 fact614 fact615 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact617 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact618 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic8 _ _ _ fact616 fact617 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact619 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact618 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact620 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic35 _ _ _ fact610 fact609 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact621 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact622 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact621 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact623 : T1Space TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact624 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact625 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact626 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact624 fact625 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact627 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact628 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact629 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact630 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact629 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact631 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ _ fact628 fact630 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact632 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact633 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact632 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact634 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact635 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact634 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact636 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact637 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic36 _ _ _ _ fact636 fact629 fact635 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact638 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact629 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact639 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ _ fact631 fact638 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact640 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact631 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact641 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic28 _ _ _ fact636 fact640 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact642 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact643 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact641 fact642 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact644 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ _ fact636 fact629 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact645 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact644 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact646 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact639 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact647 : Finite Prop := inferInstance
theorem fact648 : CompactSpace Prop :=
  propLogic1 _ _ fact647 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact649 : CompletelyNormalSpace Prop := inferInstance
theorem fact650 : T0Space Prop := inferInstance
theorem fact651 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact652 : ¬(R0Space Prop) :=
  propLogic17 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact653 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact654 : ¬(CompletelyRegularSpace Prop) :=
  propLogic3 _ _ fact653 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact655 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact656 : PreconnectedSpace Prop :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact657 : Countable Prop :=
  propLogic1 _ _ fact647 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact658 : CountablyCompactSpace Prop :=
  propLogic2 _ _ fact648 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact659 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic2 _ _ fact658 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact660 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact647 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact661 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact662 : LindelofSpace Prop :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact663 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact664 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact663 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact665 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact651 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact666 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact667 : NormalSpace Prop :=
  propLogic2 _ _ fact649 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact668 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic3 _ _ fact652 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact669 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact660 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact670 : SeqCompactSpace Prop :=
  propLogic28 _ _ _ fact648 fact657 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Prop)))
theorem fact671 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact648 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact672 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic4 _ _ fact651 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact673 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact674 : ¬(T25Space Prop) :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact675 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact648 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact676 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic21 _ _ _ fact650 fact673 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact677 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact678 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact679 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic37 _ _ _ fact677 fact678 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact680 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact681 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact682 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact683 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact684 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact685 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact686 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact687 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact686 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact688 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact689 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic38 _ _ _ _ fact680 fact688 fact679 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact690 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact691 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact690 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact692 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact693 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ fact682 fact692 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact694 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact695 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact694 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact696 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic11 _ _ _ fact695 fact687 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact697 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ _ fact680 fact688 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact698 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact683 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact699 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact700 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact699 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact701 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact702 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact688 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact703 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact704 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic30 _ _ _ fact682 fact703 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact705 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact706 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic7 _ _ _ fact703 fact698 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact707 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact708 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact709 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact710 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact711 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact712 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact713 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact714 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic6 _ _ _ fact712 fact713 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact715 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic39 _ _ _ _ fact710 fact711 fact714 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact716 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact715 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact717 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact711 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact718 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact719 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact720 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact721 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic18 _ _ _ fact719 fact720 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact722 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact717 fact721 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact723 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact724 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1148 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  propLogic1 _ _ fact711 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact725 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact726 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact727 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact728 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic28 _ _ _ fact710 fact711 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact729 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic16 _ _ _ fact728 fact720 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact730 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic20 _ _ _ fact723 fact729 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact731 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic21 _ _ _ fact725 fact714 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact732 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact713 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact733 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact734 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic28 _ _ _ fact709 fact710 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact735 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact736 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
