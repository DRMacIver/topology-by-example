/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalityBoundCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
theorem fact2 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic1 _ _ fact1 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1))
theorem fact3 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact4 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact8 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact9 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic28 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
theorem fact11 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact13 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact14 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact15 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ _ fact6 fact16 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic34 _ _ _ _ _ fact3 fact7 fact20 fact9 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4))
theorem fact22 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic31 _ _ _ fact8 fact20 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2))
theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ fact7 fact4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact29 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h40 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h39 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) fact4 h40
  exact h39
theorem fact30 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact14 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic53 _ _ _ fact0 fact32 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic33 _ _ _ _ fact3 fact7 fact2 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3))
theorem fact35 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic24 _ _ _ fact6 fact28 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
theorem fact37 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
theorem fact38 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
theorem fact39 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
theorem fact40 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact41 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic6 _ _ _ fact38 fact40 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact42 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic55 _ _ _ _ _ fact36 fact37 fact38 fact41 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem fact43 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact44 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact45 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic14 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact46 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact47 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
theorem fact48 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
theorem fact49 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic6 _ _ _ fact48 fact43 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact50 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact51 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 _ _ _ fact37 fact40 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact53 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact54 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact55 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact56 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ _ fact47 fact55 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact57 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic10 _ _ _ _ fact37 fact38 fact43 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact58 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact59 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic58 _ _ _ _ fact36 fact46 fact38 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact60 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic31 _ _ _ fact58 fact59 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem fact61 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic56 _ _ _ fact60 fact53 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact62 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact63 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic6 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact64 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact65 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact66 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact67 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact68 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact69 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h108 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h107 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) fact44 h108
  exact h107
theorem fact70 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact71 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic38 _ _ _ fact68 fact62 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact72 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ _ fact42 fact38 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact73 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic12 _ _ _ _ fact37 fact38 fact72 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact74 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 _ _ _ fact47 fact66 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact75 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic54 _ _ _ _ fact70 fact38 fact74 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact76 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ _ fact51 fact72 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact77 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact78 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact79 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h125 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h124 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic5 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact78 h125
    exact h124
theorem fact80 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact81 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic49 _ _ _ _ fact77 fact79 fact80 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact82 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h128 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h127 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact78 h128
    exact h127
theorem fact83 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic15 _ _ fact82 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact84 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact85 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h134 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h131 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic39 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact78 fact85 h134
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact87 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h137 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h136 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic13 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact77 fact78 fact84 h137
  exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h138 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h135 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic16 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact78 fact87 h138
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h140 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h139 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic16 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact78 fact87 h140
  exact h139
theorem fact90 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact91 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic9 _ _ _ fact82 fact85 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact92 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ fact86 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact93 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact94 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact95 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic34 _ _ _ _ _ fact77 fact79 fact94 fact83 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem fact96 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact97 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ fact89 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact98 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact99 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact100 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic35 _ _ _ _ fact77 fact79 fact99 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact101 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic31 _ _ _ fact100 fact94 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem fact102 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ fact89 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact103 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 _ _ _ fact90 fact87 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact104 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h168 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h167 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic5 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact78 h168
    exact h167
theorem fact105 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact106 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact107 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact108 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact109 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact110 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem fact111 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic49 _ _ _ _ fact108 fact109 fact110 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3))
theorem fact112 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem fact113 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic40 _ _ _ fact112 fact109 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact114 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem fact115 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic15 _ _ fact113 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact116 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact117 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact118 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 _ _ _ _ fact109 fact117 fact111 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact119 : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact120 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic59 _ _ _ _ _ fact108 fact109 fact116 fact111 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact121 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact122 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact123 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact124 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact125 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact126 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ _ fact108 fact125 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact127 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact120 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact128 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact129 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic17 _ _ _ fact109 fact128 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact130 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ _ fact114 fact129 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact131 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic34 _ _ _ _ _ fact108 fact109 fact125 fact115 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact132 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic10 _ _ _ _ fact108 fact109 fact111 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact133 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact134 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h220 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact135 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic38 _ _ _ fact121 fact126 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact136 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic41 _ _ _ fact133 fact135 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem fact137 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact138 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact139 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h231 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h230 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) fact122 fact132 h231
  exact h230
theorem fact140 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact132 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact141 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact142 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 _ _ _ fact123 fact132 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact143 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 _ _ _ fact114 fact138 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact144 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic54 _ _ _ _ fact141 fact109 fact143 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact145 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic23 _ _ _ fact121 fact123 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact146 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 _ _ _ fact114 fact126 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact147 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact146 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact148 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact149 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact151 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact152 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact153 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact154 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact155 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact156 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact155 fact149 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact157 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact155 fact149 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact158 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact159 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact160 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ fact150 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact161 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact162 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact163 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact164 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact165 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
theorem fact166 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
theorem fact167 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
theorem fact168 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
theorem fact169 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic14 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact170 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact171 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
theorem fact172 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic26 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact173 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact174 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact175 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
theorem fact176 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic44 _ _ _ _ fact168 fact173 fact174 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact177 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact178 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact179 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact180 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact181 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact182 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic40 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact183 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact184 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact185 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact184 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact186 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact187 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic17 _ _ _ fact183 fact186 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact188 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic15 _ _ fact177 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact189 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact190 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact189 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact191 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact192 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact193 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 _ _ fact192 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact194 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact195 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact196 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact197 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact198 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact189 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact199 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact200 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic30 _ _ _ fact192 fact197 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact201 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic17 _ _ _ fact181 fact200 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact202 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact203 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic34 _ _ _ _ _ fact179 fact181 fact202 fact188 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact204 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact205 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic41 _ _ _ fact204 fact200 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact206 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact207 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact208 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h321 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h318 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic53 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact178 fact207 h321
  exact h318
theorem fact209 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic24 _ _ _ fact195 fact184 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact210 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 _ _ fact192 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact211 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic23 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact212 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic33 _ _ _ _ fact179 fact181 fact177 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
