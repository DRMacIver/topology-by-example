/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
import TopologyByExample.Slices.CompactHausdorff.WitnessShared02
import TopologyByExample.Slices.CompactHausdorff.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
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
Generated witness proof shard 07 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp1 := TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp2 := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev sp3 := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp4 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp5 := (TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp6 := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)
private noncomputable abbrev sp7 := TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)
private theorem fact0 : ¬(Finite (sp6)) :=
  propLogic57 _ _ _ Shared03.fact56 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact1 : ¬(Countable (sp6)) :=
  propLogic57 _ _ _ Shared03.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact2 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic57 _ _ _ Shared03.fact41 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic119 _ _ _ Shared03.fact45 Shared02.fact97 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact67 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact48 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact6 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic57 _ _ _ Shared03.fact47 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact7 : ¬(FirstCountableTopology (sp6)) :=
  propLogic57 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact61 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact9 : ¬(SequentialSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact70 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact50 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact60 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact12 : ¬(SeqCompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact59 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp6)) :=
  propLogic121 _ _ _ Shared03.fact62 Shared01.fact99 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact14 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic120 _ _ _ Shared03.fact40 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact68 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact63 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact43 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact64 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact69 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic57 _ _ _ Shared03.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact54 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact42 Shared02.fact45 Shared03.fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact52 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact53 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact27 : ¬(PreconnectedSpace (sp6)) :=
  have _h56 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h58 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h58
  have _h57 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h58
    exact (inferInstance))
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact28 : CompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact42 Shared02.fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact29 : T2Space (sp6) :=
  propLogic119 _ _ _ Shared03.fact57 Shared02.fact73 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact30 : ¬(Finite (sp2)) :=
  propLogic57 _ _ _ Shared01.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact31 : ¬(Countable (sp2)) :=
  propLogic57 _ _ _ Shared01.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact32 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic88 _ _ _ Shared02.fact258 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact33 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic88 _ _ _ Shared02.fact290 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact34 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact47 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact35 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact288 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact36 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared02.fact271 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact37 : ¬(FirstCountableTopology (sp2)) :=
  propLogic88 _ _ _ Shared02.fact276 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact38 : FrechetUrysohnSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact63 Shared02.fact277 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact39 : SequentialSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact65 Shared02.fact289 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact52 Shared02.fact275 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact41 : TopologyByExample.RadialSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact75 Shared02.fact286 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact42 : SeqCompactSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact79 Shared02.fact267 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic120 _ _ _ Shared01.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic121 _ _ _ Shared01.fact44 Shared02.fact268 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact285 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact278 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact47 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact263 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact282 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact78 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact50 : ZeroDimensionalSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact81 Shared02.fact294 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact51 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic57 _ _ _ Shared01.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact61 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact53 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact41 Shared02.fact259 Shared02.fact284 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact56 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic57 _ _ _ Shared01.fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact57 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic46 _ _ _ Shared02.fact96 Shared00.fact171 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact58 : TotallyDisconnectedSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact71 fact57 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact59 : ¬(DiscreteTopology (sp2)) :=
  propLogic57 _ _ _ Shared01.fact54 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact60 : ¬(PreconnectedSpace (sp2)) :=
  propLogic36 _ _ _ fact58 fact59 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact61 : CompactSpace (sp2) :=
  propLogic119 _ _ _ Shared01.fact41 Shared02.fact259 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact62 : T2Space (sp2) :=
  propLogic119 _ _ _ Shared01.fact59 Shared02.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact63 : ¬(Finite (sp3)) :=
  propLogic57 _ _ _ Shared01.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact64 : ¬(Countable (sp3)) :=
  propLogic57 _ _ _ Shared01.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact65 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared01.fact39 Shared00.fact222 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact66 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic119 _ _ _ Shared01.fact80 Shared00.fact285 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact47 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic88 _ _ _ Shared00.fact280 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact69 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared00.fact259 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact70 : ¬(FirstCountableTopology (sp3)) :=
  propLogic88 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact71 : FrechetUrysohnSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact63 Shared00.fact269 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact72 : SequentialSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact65 Shared00.fact281 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact73 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact52 Shared00.fact267 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact74 : TopologyByExample.RadialSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact75 Shared00.fact277 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact75 : SeqCompactSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact79 Shared00.fact249 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact76 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic120 _ _ _ Shared01.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact77 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic121 _ _ _ Shared01.fact44 Shared00.fact250 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact78 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic88 _ _ _ Shared00.fact276 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact79 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic88 _ _ _ Shared00.fact270 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact80 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic88 _ _ _ Shared00.fact241 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact81 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic88 _ _ _ Shared00.fact273 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact78 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact83 : ZeroDimensionalSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact81 Shared00.fact289 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact84 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic57 _ _ _ Shared01.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact85 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact61 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact86 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact41 Shared00.fact227 Shared00.fact275 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact87 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact56 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact88 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact89 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact90 : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ Shared02.fact96 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact91 : TotallyDisconnectedSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact71 fact90 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact92 : ¬(DiscreteTopology (sp3)) :=
  propLogic57 _ _ _ Shared01.fact54 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact93 : ¬(PreconnectedSpace (sp3)) :=
  propLogic36 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact94 : CompactSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact41 Shared00.fact227 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact95 : T2Space (sp3) :=
  propLogic119 _ _ _ Shared01.fact59 Shared00.fact244 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact96 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ Shared01.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ Shared01.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared02.fact257 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic96 _ _ _ Shared02.fact256 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact47 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact280 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared02.fact270 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ¬(FirstCountableTopology (sp4)) :=
  propLogic96 _ _ _ Shared02.fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : FrechetUrysohnSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact63 Shared02.fact272 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : SequentialSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact65 Shared02.fact273 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact52 Shared02.fact274 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact75 Shared02.fact279 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact79 Shared02.fact266 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact109 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic106 _ _ _ Shared01.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ Shared01.fact44 Shared00.fact149 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact262 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact69 Shared02.fact291 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : CompletelyNormalSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact43 Shared00.fact141 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact114 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact281 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact115 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact78 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact116 : ZeroDimensionalSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact81 Shared02.fact293 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact117 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ Shared01.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact118 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact61 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact119 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic104 _ _ _ _ _ Shared01.fact41 Shared02.fact254 Shared02.fact283 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact120 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact56 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact121 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact122 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact123 : TotallyDisconnectedSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact71 Shared00.fact171 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact124 : ¬(DiscreteTopology (sp4)) :=
  propLogic98 _ _ _ Shared01.fact54 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact125 : ¬(PreconnectedSpace (sp4)) :=
  propLogic36 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact126 : CompactSpace (sp4) :=
  propLogic100 _ _ _ Shared01.fact41 Shared02.fact254 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact127 : T2Space (sp4) :=
  propLogic100 _ _ _ Shared01.fact59 Shared02.fact255 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact128 : ¬(Finite (sp5)) :=
  propLogic57 _ _ _ Shared01.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact129 : ¬(Countable (sp5)) :=
  propLogic57 _ _ _ Shared01.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact130 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared01.fact39 Shared03.fact236 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact131 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic119 _ _ _ Shared01.fact80 Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact132 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact47 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact133 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic88 _ _ _ Shared01.fact135 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact134 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared01.fact122 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact135 : ¬(FirstCountableTopology (sp5)) :=
  propLogic88 _ _ _ Shared03.fact244 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact136 : FrechetUrysohnSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact63 Shared01.fact124 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact137 : SequentialSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact65 Shared01.fact125 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact138 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact52 Shared01.fact126 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact139 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact75 Shared01.fact139 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact140 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact79 Shared03.fact248 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact141 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared01.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact142 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared01.fact44 Shared01.fact116 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact143 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic88 _ _ _ Shared03.fact245 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact144 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact69 Shared03.fact255 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact145 : CompletelyNormalSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact43 Shared01.fact111 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact146 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic88 _ _ _ Shared01.fact136 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact147 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact78 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact148 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact81 Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact149 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic57 _ _ _ Shared01.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact150 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact61 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact151 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact41 Shared03.fact238 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact152 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact56 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact153 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact154 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact155 : TotallyDisconnectedSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact71 Shared01.fact142 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact156 : ¬(DiscreteTopology (sp5)) :=
  propLogic57 _ _ _ Shared01.fact54 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact157 : ¬(PreconnectedSpace (sp5)) :=
  propLogic36 _ _ _ fact155 fact156 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact158 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact41 Shared03.fact238 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact159 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared01.fact59 Shared03.fact240 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h325 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h324 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic23 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared01.fact45 Shared01.fact42 Shared01.fact46 h325
  exact h324
private theorem fact161 : ¬(Finite (sp0)) :=
  have _h327 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h328 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact162 : ¬(Countable (sp0)) :=
  have _h331 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h332 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact163 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic34 _ _ _ Shared03.fact5 Shared03.fact117 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact164 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic34 _ _ _ Shared03.fact39 Shared03.fact139 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h339 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h340 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact166 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h343 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic29 _ _ Shared03.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact167 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h346 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic29 _ _ Shared03.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact168 : FirstCountableTopology (sp0) :=
  propLogic34 _ _ _ Shared03.fact4 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact169 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp0)))
private theorem fact170 : SequentialSpace (sp0) :=
  propLogic99 _ _ _ _ _ _ _ _ _ Shared03.fact2 Shared03.fact3 Shared03.fact4 Shared03.fact125 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact171 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic101 _ _ _ _ _ _ _ Shared03.fact2 Shared03.fact3 Shared03.fact19 Shared03.fact126 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact172 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact173 : SeqCompactSpace (sp0) :=
  propLogic34 _ _ _ Shared03.fact38 Shared03.fact138 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact174 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h361 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h362 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic106 _ _ _ Shared03.fact26 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact175 : T2Space (sp0) :=
  propLogic34 _ _ _ Shared03.fact3 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact176 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic2 _ _ _ fact175 fact173 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact177 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h369 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic29 _ _ Shared03.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact178 : T1Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ Shared03.fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact179 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
private theorem fact180 : ¬(DiscreteTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact181 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ Shared03.fact35 fact178 Shared03.fact116 fact180 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact182 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact175 fact181 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact183 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h380 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h381 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic107 _ _ _ Shared03.fact31 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h384 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h385 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact37 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact185 : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
private theorem fact186 : ZeroDimensionalSpace (sp0) :=
  propLogic34 _ _ _ Shared03.fact8 fact185 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact187 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h390 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic29 _ _ Shared03.fact24 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact188 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h393 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h394 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic107 _ _ _ Shared03.fact27 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact189 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h397 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h398 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic108 _ _ _ _ _ Shared03.fact2 Shared03.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact190 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h401 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h402 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact22 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact191 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h405 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h406 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared03.fact129 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact192 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic34 _ _ _ Shared03.fact1 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact193 : ¬(PreconnectedSpace (sp0)) :=
  have _h411 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h412 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact194 : CompactSpace (sp0) :=
  propLogic34 _ _ _ Shared03.fact2 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact195 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic8 _ _ _ Shared03.fact115 Shared03.fact129 (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact196 : ¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic19 _ _ _ _ Shared03.fact114 Shared03.fact115 fact179 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact197 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic30 _ _ _ Shared03.fact124 fact180 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact198 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic43 _ _ _ fact178 fact197 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
private theorem fact199 : ¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic36 _ _ _ Shared03.fact115 fact197 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact200 : ¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic6 _ _ _ _ _ Shared03.fact114 Shared03.fact115 fact195 Shared03.fact121 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := by
  have h429 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FirstCountableCorsonNonEberlein.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
  have h428 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) Shared03.fact122 Shared03.fact135 h429
  exact h428
private theorem fact202 : Cardinal.mk Bool < Cardinal.continuum :=
  propLogic0 _ _ Shared02.fact75 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Bool)))
private theorem fact203 : Cardinal.mk Bool ≤ Cardinal.continuum :=
  propLogic0 _ _ fact202 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Bool)) (h1 := h1))
private theorem fact204 : ∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ Shared02.fact63 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Bool)))
private theorem fact205 : FrechetUrysohnSpace Bool :=
  propLogic1 _ _ Shared02.fact83 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
private theorem fact206 : SequentialSpace Bool :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
private theorem fact207 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic0 _ _ Shared02.fact62 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
private theorem fact208 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h446 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h445 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic1 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) Shared02.fact49 h446
    exact h445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : TopologyByExample.RadialSpace Bool := by
  first
  | infer_instance
  |
    have h447 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (TopologyByExample.RadialSpace Bool) := by
      clear * - 
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Bool)
    have h444 : TopologyByExample.RadialSpace Bool := propLogic1 (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (TopologyByExample.RadialSpace Bool) fact209 h447
    exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h450 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * - 
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h449 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact209 h450
    exact h449
private theorem fact212 : ¬(TopologyByExample.ContainsBetaNat Bool) :=
  propLogic21 _ _ fact211 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Bool)))
private theorem fact213 : PerfectlyNormalSpace Bool :=
  propLogic1 _ _ Shared02.fact57 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
private theorem fact214 : TopologyByExample.HereditarilyParacompactSpace Bool :=
  propLogic1 _ _ Shared02.fact44 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (Bool)))
private theorem fact215 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
private theorem fact216 : ExtremallyDisconnected Bool :=
  propLogic1 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
private theorem fact217 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic47 _ _ Shared01.fact39 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact218 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic47 _ _ Shared01.fact80 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact219 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic47 _ _ Shared01.fact45 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact220 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic47 _ _ Shared01.fact50 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
private theorem fact221 : SequentialSpace (sp7) :=
  propLogic47 _ _ Shared01.fact65 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)))
private theorem fact222 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic95 _ _ _ _ Shared01.fact41 Shared01.fact59 Shared01.fact52 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
private theorem fact223 : HereditarilyLindelofSpace (sp7) :=
  propLogic34 _ _ _ Shared01.fact297 Shared01.fact300 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp7)))
private theorem fact224 : RegularSpace (sp7) :=
  propLogic1 _ _ Shared01.fact77 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact225 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic50 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp7)))
private theorem fact226 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic47 _ _ Shared01.fact51 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact227 : ¬(PreirreducibleSpace (sp7)) :=
  propLogic4 _ _ Shared01.fact317 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp7)))
private theorem fact228 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic5 _ _ _ Shared01.fact303 fact227 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp7)))
private theorem fact229 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic75 _ _ Shared01.fact60 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact230 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic75 _ _ Shared01.fact56 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact231 : ¬(SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ Shared03.fact131 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact232 : ¬(SecondCountableTopology (sp1)) :=
  propLogic75 _ _ fact231 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact233 : ¬(Finite (sp1)) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact234 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic61 _ _ Shared03.fact131 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact235 : ¬(Countable (sp1)) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact236 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic47 _ _ Shared03.fact117 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact237 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic47 _ _ Shared03.fact139 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact238 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic75 _ _ Shared03.fact135 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact239 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ Shared03.fact123 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact240 : FirstCountableTopology (sp1) :=
  propLogic47 _ _ Shared03.fact116 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact241 : FrechetUrysohnSpace (sp1) :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp1)))
private theorem fact242 : SequentialSpace (sp1) :=
  propLogic47 _ _ Shared03.fact125 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact243 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic95 _ _ _ _ Shared03.fact114 Shared03.fact115 Shared03.fact126 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact244 : TopologyByExample.RadialSpace (sp1) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact245 : SeqCompactSpace (sp1) :=
  propLogic47 _ _ Shared03.fact138 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact246 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h519 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic27 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact247 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic61 _ _ Shared03.fact121 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact248 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic61 _ _ Shared03.fact136 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact249 : T2Space (sp1) :=
  propLogic1 _ _ Shared03.fact115 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact250 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic29 _ _ Shared03.fact136 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact251 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic8 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact252 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic61 _ _ Shared03.fact132 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h534 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h537 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact255 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h541 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact256 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp1)))
private theorem fact257 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic75 _ _ fact195 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact258 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic75 _ _ Shared03.fact128 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact259 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic61 _ _ Shared03.fact129 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact260 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic47 _ _ Shared03.fact122 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact261 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact262 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact263 : CompactSpace (sp1) :=
  have _h557 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic1 _ _ Shared03.fact114 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨fact28, fact29⟩, realises16⟩
-- 0000000011111100000010000000: sum(double-arrow, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact61, fact62⟩, realises39⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact94, fact95⟩, realises40⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact126, fact127⟩, realises56⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_true fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact158, fact159⟩, realises57⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨Shared01.fact60, Shared01.fact49, Shared01.fact39, Shared01.fact80, Shared01.fact47, Shared01.fact45, Shared01.fact50, Shared01.fact55, Shared01.fact63, Shared01.fact65, Shared01.fact52, Shared01.fact75, Shared01.fact79, Shared01.fact67, Shared01.fact44, Shared01.fact74, Shared01.fact69, Shared01.fact43, Shared01.fact51, Shared01.fact78, Shared01.fact81, Shared01.fact62, Shared01.fact61, Shared01.fact42, Shared01.fact56, Shared01.fact57, Shared01.fact48, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false Shared01.fact60) (dec_false Shared01.fact49) (dec_true Shared01.fact39) (dec_true Shared01.fact80) (dec_false Shared01.fact47) (dec_true Shared01.fact45) (dec_true Shared01.fact50) (dec_true Shared01.fact55) (dec_true Shared01.fact63) (dec_true Shared01.fact65) (dec_true Shared01.fact52) (dec_true Shared01.fact75) (dec_true Shared01.fact79) (dec_true Shared01.fact67) (dec_false Shared01.fact44) (dec_true Shared01.fact74) (dec_true Shared01.fact69) (dec_true Shared01.fact43) (dec_true Shared01.fact51) (dec_false Shared01.fact78) (dec_true Shared01.fact81) (dec_false Shared01.fact62) (dec_false Shared01.fact61) (dec_true Shared01.fact42) (dec_false Shared01.fact56) (dec_false Shared01.fact57) (dec_false Shared01.fact48) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨Shared01.fact41, Shared01.fact59⟩, realises90⟩
-- 0011000111111100000010000010: product(alexandroff-duplicate-cantor, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact176, fact177, fact182, fact181, fact183, fact184, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  Core.mk_realises 68173708 (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_false fact176) (dec_false fact177) (dec_false fact182) (dec_false fact181) (dec_false fact183) (dec_false fact184) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact194, fact175⟩, realises105⟩
-- 0011000111111100110010000010: first-countable-corson-non-eberlein
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) := ⟨fact195, fact196, Shared03.fact117, Shared03.fact139, Shared03.fact135, Shared03.fact131, Shared03.fact123, Shared03.fact116, Shared03.fact124, Shared03.fact125, Shared03.fact126, Shared03.fact137, Shared03.fact138, fact198, Shared03.fact121, Shared03.fact136, Shared03.fact118, Shared03.fact119, Shared03.fact132, fact179, fact185, fact199, fact200, fact201, Shared03.fact128, Shared03.fact129, Shared03.fact122, Shared03.fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow (TopologyByExample.FirstCountableCorsonNonEberlein.Space) = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  Core.mk_realises 68370316 (dec_false fact195) (dec_false fact196) (dec_true Shared03.fact117) (dec_true Shared03.fact139) (dec_false Shared03.fact135) (dec_false Shared03.fact131) (dec_false Shared03.fact123) (dec_true Shared03.fact116) (dec_true Shared03.fact124) (dec_true Shared03.fact125) (dec_true Shared03.fact126) (dec_true Shared03.fact137) (dec_true Shared03.fact138) (dec_true fact198) (dec_false Shared03.fact121) (dec_false Shared03.fact136) (dec_true Shared03.fact118) (dec_true Shared03.fact119) (dec_false Shared03.fact132) (dec_false fact179) (dec_true fact185) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false Shared03.fact128) (dec_false Shared03.fact129) (dec_true Shared03.fact122) (dec_false Shared03.fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FirstCountableCorsonNonEberlein.Space), inferInstance, ⟨Shared03.fact114, Shared03.fact115⟩, realises108⟩
-- 1111111111111001111111111110: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (Finite Bool) ∧ (Countable Bool) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Bool) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.SeparableSpace Bool) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (SequentialSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) ∧ (TopologyByExample.RadialSpace Bool) ∧ (SeqCompactSpace Bool) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat Bool)) ∧ (PerfectlyNormalSpace Bool) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool) ∧ (CompletelyNormalSpace Bool) ∧ (TopologyByExample.HereditarilySeparableSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (ExtremallyDisconnected Bool) ∧ (TopologyByExample.FSpace Bool) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Bool) ∧ (TopologyByExample.EberleinCompactSpace Bool) ∧ (TopologyByExample.CorsonCompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) := ⟨Shared02.fact44, Shared02.fact75, fact203, Shared02.fact97, Shared02.fact57, Shared02.fact63, fact204, Shared02.fact83, fact205, fact206, fact208, fact210, Shared02.fact76, Shared01.fact99, fact212, fact213, fact214, fact211, fact207, fact215, Shared02.fact50, fact216, Shared01.fact96, fact209, Shared02.fact70, Shared02.fact58, Shared02.fact59, Shared02.fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow (Bool) = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  Core.mk_realises 134193151 (dec_true Shared02.fact44) (dec_true Shared02.fact75) (dec_true fact203) (dec_true Shared02.fact97) (dec_true Shared02.fact57) (dec_true Shared02.fact63) (dec_true fact204) (dec_true Shared02.fact83) (dec_true fact205) (dec_true fact206) (dec_true fact208) (dec_true fact210) (dec_true Shared02.fact76) (dec_false Shared01.fact99) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_true fact211) (dec_true fact207) (dec_true fact215) (dec_true Shared02.fact50) (dec_true fact216) (dec_true Shared01.fact96) (dec_true fact209) (dec_true Shared02.fact70) (dec_true Shared02.fact58) (dec_true Shared02.fact59) (dec_false Shared02.fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared02.fact45, Shared02.fact73⟩, realises129⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨Shared01.fact311, Shared01.fact308, fact217, fact218, Shared01.fact318, fact219, fact220, Shared01.fact306, Shared01.fact313, fact221, fact222, Shared01.fact319, Shared01.fact314, Shared01.fact315, Shared01.fact304, Shared01.fact300, fact225, Shared01.fact301, fact226, Shared01.fact320, Shared01.fact321, fact228, Shared01.fact312, fact229, fact230, Shared01.fact309, Shared01.fact305, Shared01.fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false Shared01.fact311) (dec_false Shared01.fact308) (dec_true fact217) (dec_true fact218) (dec_false Shared01.fact318) (dec_true fact219) (dec_true fact220) (dec_true Shared01.fact306) (dec_true Shared01.fact313) (dec_true fact221) (dec_true fact222) (dec_true Shared01.fact319) (dec_true Shared01.fact314) (dec_true Shared01.fact315) (dec_false Shared01.fact304) (dec_true Shared01.fact300) (dec_true fact225) (dec_true Shared01.fact301) (dec_true fact226) (dec_false Shared01.fact320) (dec_false Shared01.fact321) (dec_false fact228) (dec_false Shared01.fact312) (dec_false fact229) (dec_false fact230) (dec_false Shared01.fact309) (dec_false Shared01.fact305) (dec_true Shared01.fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨Shared01.fact299, Shared01.fact310⟩, realises158⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨fact233, fact235, fact236, fact237, fact238, fact234, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact251, fact250, fact252, fact253, fact254, fact256, fact255, fact257, fact258, fact259, fact260, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false fact233) (dec_false fact235) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_false fact234) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact251) (dec_false fact250) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact255) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact263, fact249⟩, realises169⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
