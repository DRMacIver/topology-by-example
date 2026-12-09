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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
import TopologyByExample.Theorems.Realcompact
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
public import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared00
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
theorem fact2 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic0 _ _ fact1 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1))
theorem fact3 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact4 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact8 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact9 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
theorem fact11 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact13 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact15 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact16 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ _ fact6 fact18 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact21 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ _ _ fact3 fact7 fact22 fact9 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4))
theorem fact24 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ _ fact8 fact22 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2))
theorem fact26 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ _ fact7 fact4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact30 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h42 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) fact4 h42
  exact h41
theorem fact31 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ _ fact0 fact33 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic10 _ _ _ _ fact3 fact7 fact2 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact6 fact29 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
theorem fact38 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact39 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
theorem fact40 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact41 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
theorem fact42 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
theorem fact43 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact44 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic13 _ _ _ _ _ fact39 fact41 fact43 fact38 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4))
theorem fact45 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact46 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic14 _ _ _ fact37 fact41 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact47 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ _ fact39 fact46 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact48 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic15 _ _ fact37 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact49 : CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact50 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
theorem fact51 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact52 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact53 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic16 _ _ _ fact51 fact52 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact54 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact55 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact56 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5 _ _ _ fact43 fact55 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact57 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact58 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic17 _ _ _ _ fact39 fact41 fact38 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact59 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ _ fact41 fact40 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact60 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact61 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h92 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h91 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact40 h92
  exact h91
theorem fact62 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic18 _ _ _ _ fact39 fact41 fact46 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact63 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic19 _ _ _ _ fact39 fact41 fact46 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact64 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5 _ _ _ fact49 fact46 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact65 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
theorem fact66 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact67 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact68 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h101 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h100 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact67 h101
    exact h100
theorem fact69 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact70 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic20 _ _ _ _ fact66 fact68 fact69 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact71 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h104 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h103 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact67 h104
    exact h103
theorem fact72 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic21 _ _ fact71 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact73 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact74 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact75 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h110 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h107 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic22 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact67 fact74 h110
  exact h107
theorem fact76 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact77 : NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact78 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact79 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h120 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h119 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic19 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact66 fact67 fact73 h120
  exact h119
theorem fact80 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact81 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic23 _ _ _ _ fact76 fact77 fact80 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact82 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h124 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h123 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic24 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact67 fact79 h124
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact83 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h126 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h125 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic24 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact67 fact79 h126
  exact h125
theorem fact84 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ _ fact71 fact74 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact86 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact87 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 _ _ _ _ _ fact66 fact68 fact86 fact72 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem fact88 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact89 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact90 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact91 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact92 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 _ _ _ _ fact66 fact68 fact91 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ _ fact92 fact86 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem fact94 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact95 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h148 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h147 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact67 h148
    exact h147
theorem fact96 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact97 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact98 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic26 _ _ fact97 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact99 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact100 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
theorem fact101 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact102 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact103 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact104 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact105 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic28 _ _ fact104 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact106 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact107 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact108 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic26 _ _ fact107 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact109 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
theorem fact110 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact111 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact110 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact112 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ _ fact111 fact105 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact114 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic29 _ _ fact113 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact115 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ _ fact108 fact115 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
theorem fact117 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact118 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact119 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact120 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact121 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact122 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact123 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic31 _ _ _ fact118 fact122 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact124 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact125 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic29 _ _ fact124 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact126 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact127 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact106 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact128 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact129 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact130 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact131 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic32 _ _ _ fact117 fact130 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact132 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact133 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ _ _ fact130 fact117 fact132 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact134 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact135 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact136 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact137 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact138 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact139 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic20 _ _ _ _ fact136 fact137 fact138 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact140 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact141 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic34 _ _ _ fact140 fact137 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact144 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic35 _ _ _ _ fact142 fact137 fact143 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact146 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact147 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact148 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic36 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact149 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ fact141 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact150 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact151 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact152 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic37 _ _ _ _ fact137 fact151 fact139 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact153 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact154 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic25 _ _ _ _ fact136 fact137 fact143 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic38 _ _ _ _ _ fact136 fact137 fact154 fact138 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4))
theorem fact156 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact157 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact158 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact159 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact160 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact161 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact154 fact160 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact162 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic36 _ _ _ fact137 fact161 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact163 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ _ fact154 fact160 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact164 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic39 _ _ _ _ fact145 fact137 fact163 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact165 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ _ fact136 fact137 fact139 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact166 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h260 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h259 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic40 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) fact157 fact165 h260
  exact h259
theorem fact168 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact169 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact158 fact165 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact170 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact171 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic41 _ _ _ fact143 fact170 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact172 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact173 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem fact174 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic0 _ _ fact173 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact175 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact176 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact177 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact178 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact179 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic21 _ _ fact174 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem fact180 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact181 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact182 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact183 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic36 _ _ _ fact180 fact182 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact184 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact185 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact186 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact187 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact188 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact189 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact190 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
theorem fact191 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact192 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic42 _ _ _ fact186 fact185 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact193 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic22 _ _ _ fact187 fact182 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact194 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact186 fact182 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact195 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact196 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact197 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic34 _ _ _ fact195 fact196 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact198 : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact199 : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic36 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space)))
theorem fact200 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact178 fact199 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact201 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact202 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact203 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ _ _ fact175 fact195 fact202 fact179 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
theorem fact204 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition205 : Nonempty TopologyByExample.Helly.Space := by
  have h320 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h320
theorem fact206 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h321 : Nonempty TopologyByExample.Helly.Space := condition205
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact207 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic42 _ _ _ fact189 fact192 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact208 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic43 _ _ _ fact204 fact207 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact209 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact195 fact176 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact210 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h330 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h329 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) fact176 h330
  exact h329
theorem fact211 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact212 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact213 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact214 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem fact215 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic44 _ _ _ _ _ fact175 fact195 fact187 fact185 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact216 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic45 _ _ _ fact189 fact191 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact217 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic10 _ _ _ _ fact175 fact195 fact174 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3))
theorem fact218 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact213 fact181 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact219 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem fact220 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact219 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem fact221 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact222 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact221 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact223 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic46 _ _ _ fact220 fact222 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
theorem fact224 : Finite Bool :=
  have h355 : Finite Bool := inferInstance
  let : Finite Bool := h355
  (by
    let X := Bool
    let h_finite := h355
    exact (inferInstance))
theorem fact225 : CompactSpace Bool :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact226 : CompactSpace (ℕ → Bool) :=
  propLogic47 _ _ fact225 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact227 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact228 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact226 fact227 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact229 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact230 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h365 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h365
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h365
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact231 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact229 fact230 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact232 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact233 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact234 : T2Space Bool :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact235 : T1Space Bool :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact236 : T1Space (ℕ → Bool) :=
  propLogic47 _ _ fact235 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact237 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact238 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact239 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact240 : FirstCountableTopology (ℕ → Bool) :=
  propLogic47 _ _ fact239 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact241 : ¬(Subsingleton Bool) :=
  have h384 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h384
  (by
    let X := Bool
    let h_nontrivial := h384
    exact (not_subsingleton X))
theorem fact242 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic48 _ _ fact241 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact243 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic49 _ _ _ _ _ _ _ _ _ fact231 fact236 fact240 fact242 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact244 : T2Space (ℕ → Bool) :=
  propLogic47 _ _ fact234 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact245 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact246 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact247 : Countable Bool :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact248 : SeqCompactSpace Bool :=
  propLogic41 _ _ _ fact225 fact247 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact249 : SeqCompactSpace (ℕ → Bool) :=
  propLogic47 _ _ fact248 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact250 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact251 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact252 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2 _ _ _ fact246 fact251 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact253 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic50 _ _ _ fact225 fact233 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact254 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact255 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact256 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact257 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact258 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact259 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact260 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact256 fact259 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition261 : Nonempty (ℕ → Bool) := by
  have h418 : Nonempty (ℕ → Bool) := inferInstance
  exact h418
theorem fact262 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h419 : Nonempty (ℕ → Bool) := condition261
  propLogic29 _ _ fact260 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact263 : SecondCountableTopology (ℕ → Bool) :=
  propLogic47 _ _ fact238 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact264 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact265 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact266 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact267 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic52 _ _ _ _ fact227 fact245 fact266 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact268 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact269 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact270 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic53 _ _ _ _ _ _ _ fact226 fact244 fact265 fact269 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact271 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h436 : Nonempty (ℕ → Bool) := condition261
  propLogic29 _ _ fact230 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact272 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact273 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic8 _ _ _ fact246 fact243 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact274 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact275 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition276 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h448 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h448
theorem fact277 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h447 : Nonempty (ℕ → Bool) := condition261
  have _h449 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition276
  propLogic54 _ _ _ fact275 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact278 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h453 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h452 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic55 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact227 fact266 fact230 h453
  exact h452
theorem fact279 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h454 : Nonempty (ℕ → Bool) := condition261
  have _h455 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition276
  propLogic56 _ _ _ _ _ fact227 fact278 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact280 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h458 : Nonempty (ℕ → Bool) := condition261
  propLogic29 _ _ fact231 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact281 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact282 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic48 _ _ fact241 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact283 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h465 : Nonempty (ℕ → Bool) := condition261
  have _h466 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition276
  propLogic57 _ _ _ fact282 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact284 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h469 : Nonempty (ℕ → Bool) := condition261
  propLogic29 _ _ fact274 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact285 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic58 _ _ _ _ _ _ _ _ _ fact226 fact244 fact240 fact268 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact286 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact287 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
theorem fact288 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ _ fact227 fact245 fact222 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact289 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact290 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact291 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic47 _ _ fact290 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact292 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact293 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact294 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact295 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact296 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic59 _ _ _ fact294 fact295 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact297 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact298 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact299 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
theorem fact300 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact301 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact302 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact303 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic60 _ _ _ _ _ fact299 fact297 fact300 fact302 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4))
theorem fact304 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
theorem fact305 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ fact304 fact296 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact306 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact307 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic15 _ _ fact303 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact308 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact309 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact310 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact311 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
theorem fact312 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic17 _ _ _ _ fact297 fact300 fact296 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact313 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact314 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic18 _ _ _ _ fact297 fact300 fact313 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact315 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact316 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact317 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic12 _ _ fact316 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact318 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ fact300 fact298 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact319 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact319 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact321 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h521 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h520 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) fact298 h521
  exact h520
theorem fact322 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact323 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact324 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact325 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic5 _ _ _ fact308 fact313 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact326 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact327 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic61 _ _ fact139 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition328 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h531 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h531
theorem fact329 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h532 : Nonempty TopologyByExample.FortTwoToC.Space := condition328
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact330 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic29 _ _ fact169 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact331 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact332 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact333 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic61 _ _ fact149 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact334 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic47 _ _ fact135 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact335 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact336 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact337 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic47 _ _ fact154 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact338 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact339 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic61 _ _ fact138 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared00
