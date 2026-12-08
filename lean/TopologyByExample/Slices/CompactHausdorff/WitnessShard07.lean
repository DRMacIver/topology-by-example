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
import TopologyByExample.Spaces.PowerCardinalities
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
  propLogic91 _ _ _ Shared02.fact18 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact1 : ¬(Countable (sp6)) :=
  propLogic91 _ _ _ Shared02.fact9 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact2 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic91 _ _ _ Shared02.fact1 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic92 _ _ _ Shared02.fact5 Shared00.fact91 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact8 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact6 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ Shared02.fact7 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact7 : ¬(FirstCountableTopology (sp6)) :=
  propLogic91 _ _ _ Shared02.fact19 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact22 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact9 : ¬(SequentialSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact31 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact10 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact21 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact12 : ¬(SeqCompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact20 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp6)) :=
  propLogic99 _ _ _ Shared02.fact23 Shared00.fact85 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact14 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic98 _ _ _ Shared02.fact0 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact29 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact3 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact25 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact30 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact32 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic91 _ _ _ Shared02.fact15 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact14 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ Shared02.fact2 Shared00.fact68 Shared02.fact27 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact12 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact13 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact6 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact27 : ¬(PreconnectedSpace (sp6)) :=
  have _h56 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h58 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h58
  have _h57 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h58
    exact (inferInstance))
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact28 : CompactSpace (sp6) :=
  propLogic92 _ _ _ Shared02.fact2 Shared00.fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact29 : T2Space (sp6) :=
  propLogic92 _ _ _ Shared02.fact16 Shared00.fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact30 : ¬(Finite (sp2)) :=
  propLogic91 _ _ _ Shared02.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact31 : ¬(Countable (sp2)) :=
  propLogic91 _ _ _ Shared02.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact32 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h70 : Nonempty (ℕ → Bool) := inferInstance
  have _h71 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic96 _ _ _ Shared00.fact97 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact32 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h76 : Nonempty (ℕ → Bool) := inferInstance
  have _h77 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic96 _ _ _ Shared00.fact96 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact35 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic96 _ _ _ fact34 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact37 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h84 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact110 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact38 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic96 _ _ _ fact37 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact39 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact113 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ fact39 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact41 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h94 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact123 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact42 : ¬(FirstCountableTopology (sp2)) :=
  propLogic96 _ _ _ fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact43 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared00.fact76 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact44 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact43 Shared00.fact93 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact46 : FrechetUrysohnSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact128 fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact47 : CompactSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact68 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact48 : T2Space (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact88 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact49 : FirstCountableTopology (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact84 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact50 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic156 _ _ _ _ _ _ _ _ _ fact47 fact48 fact49 Shared00.fact114 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : SequentialSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact130 fact50 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact52 : SecondCountableTopology (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact83 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact53 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact54 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact55 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic158 _ _ _ _ _ _ _ fact47 fact48 fact54 Shared00.fact115 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact56 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact117 fact55 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact57 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact58 : TopologyByExample.RadialSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact140 fact57 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact59 : SeqCompactSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact87 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact60 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact59 Shared00.fact112 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : SeqCompactSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact144 fact60 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact62 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic98 _ _ _ Shared02.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact63 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact48 Shared00.fact95 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic2 _ _ _ fact63 fact60 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact65 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic99 _ _ _ Shared02.fact109 fact64 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact66 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h145 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact127 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic96 _ _ _ fact66 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact68 : T1Space (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact89 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact69 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic84 _ _ Shared00.fact72 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact70 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic85 _ _ _ _ _ _ _ _ _ Shared00.fact127 fact68 fact49 fact69 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic8 _ _ _ fact63 fact70 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact72 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic96 _ _ _ fact71 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact73 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ fact70 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact74 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h162 : Nonempty (ℕ → Bool) := inferInstance
  have _h163 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic145 _ _ _ Shared00.fact124 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact75 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic96 _ _ _ fact74 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact76 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact77 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact70 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact78 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact77 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ZeroDimensionalSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact146 fact78 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact80 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic91 _ _ _ Shared02.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact81 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact47 Shared00.fact94 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact83 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h182 : Nonempty (ℕ → Bool) := inferInstance
  have _h183 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic152 _ _ _ _ _ Shared00.fact94 Shared00.fact125 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact84 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared02.fact106 fact82 fact83 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact85 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact86 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact87 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact88 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared00.fact90 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact89 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic143 _ _ _ fact88 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : TotallyDisconnectedSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact136 fact89 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact91 : ¬(DiscreteTopology (sp2)) :=
  propLogic91 _ _ _ Shared02.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : ¬(PreconnectedSpace (sp2)) :=
  propLogic26 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact93 : CompactSpace (sp2) :=
  propLogic92 _ _ _ Shared02.fact106 fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact94 : T2Space (sp2) :=
  propLogic92 _ _ _ Shared02.fact124 fact63 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact95 : ¬(Finite (sp3)) :=
  propLogic91 _ _ _ Shared02.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact96 : ¬(Countable (sp3)) :=
  propLogic91 _ _ _ Shared02.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact97 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact98 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact97 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact99 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic143 _ _ _ fact98 Shared01.fact110 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact100 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic92 _ _ _ Shared02.fact104 fact99 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact101 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared00.fact91 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact102 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact101 Shared01.fact145 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact103 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic92 _ _ _ Shared02.fact145 fact102 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact105 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h226 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact137 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact106 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic96 _ _ _ fact105 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact107 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h231 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact124 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact108 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ fact107 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact109 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h236 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact122 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact110 : ¬(FirstCountableTopology (sp3)) :=
  propLogic96 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact111 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact43 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact112 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact113 : FrechetUrysohnSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact128 fact112 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact114 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic156 _ _ _ _ _ _ _ _ _ fact47 fact48 fact49 Shared01.fact127 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact115 : SequentialSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact130 fact114 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact116 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic158 _ _ _ _ _ _ _ fact47 fact48 fact54 Shared01.fact128 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact117 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact117 fact116 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact118 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact119 : TopologyByExample.RadialSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact140 fact118 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact120 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact59 Shared01.fact117 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact121 : SeqCompactSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact144 fact120 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact122 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic98 _ _ _ Shared02.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact123 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact48 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact124 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2 _ _ _ fact123 fact120 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact125 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic99 _ _ _ Shared02.fact109 fact124 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact126 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h271 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact140 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact127 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic96 _ _ _ fact126 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact128 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic85 _ _ _ _ _ _ _ _ _ Shared01.fact140 fact68 fact49 fact69 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact129 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic8 _ _ _ fact123 fact128 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact130 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic96 _ _ _ fact129 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact131 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic96 _ _ _ fact128 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact132 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h284 : Nonempty (ℕ → Bool) := inferInstance
  have _h285 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic145 _ _ _ Shared01.fact138 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact133 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic96 _ _ _ fact132 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact135 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact77 Shared01.fact114 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact136 : ZeroDimensionalSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact146 fact135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact137 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic91 _ _ _ Shared02.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact138 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact139 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact47 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact140 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h302 : Nonempty (ℕ → Bool) := inferInstance
  have _h303 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic152 _ _ _ _ _ Shared01.fact112 Shared01.fact139 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact141 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared02.fact106 fact139 fact140 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact142 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact143 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact144 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact145 : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic143 _ _ _ fact88 Shared01.fact144 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact146 : TotallyDisconnectedSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact136 fact145 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact147 : ¬(DiscreteTopology (sp3)) :=
  propLogic91 _ _ _ Shared02.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact148 : ¬(PreconnectedSpace (sp3)) :=
  propLogic26 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact149 : CompactSpace (sp3) :=
  propLogic92 _ _ _ Shared02.fact106 fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact150 : T2Space (sp3) :=
  propLogic92 _ _ _ Shared02.fact124 fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact151 : ¬(Finite (sp4)) :=
  propLogic64 _ _ _ Shared02.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : ¬(Countable (sp4)) :=
  propLogic64 _ _ _ Shared02.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact153 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared00.fact97 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact154 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic62 _ _ _ Shared00.fact96 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact155 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact156 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact157 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared00.fact113 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact158 : ¬(FirstCountableTopology (sp4)) :=
  propLogic62 _ _ _ Shared00.fact123 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact159 : FrechetUrysohnSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact128 Shared00.fact108 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact160 : SequentialSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact130 Shared00.fact114 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact161 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact117 Shared00.fact115 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact162 : TopologyByExample.RadialSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact140 Shared00.fact109 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact163 : SeqCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact144 Shared00.fact112 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact164 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic73 _ _ _ Shared02.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact165 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic69 _ _ _ Shared02.fact109 Shared00.fact107 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact166 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact127 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact167 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact134 Shared00.fact98 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact168 : CompletelyNormalSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact108 Shared00.fact99 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact169 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact124 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact170 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact171 : ZeroDimensionalSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact146 Shared00.fact102 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact172 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic64 _ _ _ Shared02.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact173 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact174 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic71 _ _ _ _ _ Shared02.fact106 Shared00.fact94 Shared00.fact125 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact175 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact176 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact177 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact178 : TotallyDisconnectedSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact136 Shared00.fact129 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact179 : ¬(DiscreteTopology (sp4)) :=
  propLogic64 _ _ _ Shared02.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact180 : ¬(PreconnectedSpace (sp4)) :=
  propLogic26 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact181 : CompactSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact106 Shared00.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact182 : T2Space (sp4) :=
  propLogic66 _ _ _ Shared02.fact124 Shared00.fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact183 : ¬(Finite (sp5)) :=
  propLogic91 _ _ _ Shared02.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact184 : ¬(Countable (sp5)) :=
  propLogic91 _ _ _ Shared02.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact185 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic92 _ _ _ Shared02.fact104 Shared01.fact110 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact186 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic92 _ _ _ Shared02.fact145 Shared01.fact145 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact187 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact188 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic96 _ _ _ Shared01.fact137 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact189 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared01.fact124 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact190 : ¬(FirstCountableTopology (sp5)) :=
  propLogic96 _ _ _ Shared01.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact191 : FrechetUrysohnSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact128 Shared01.fact126 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact192 : SequentialSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact130 Shared01.fact127 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact193 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact117 Shared01.fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact194 : TopologyByExample.RadialSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact140 Shared01.fact141 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact195 : SeqCompactSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact144 Shared01.fact117 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact196 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic98 _ _ _ Shared02.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact197 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic99 _ _ _ Shared02.fact109 Shared01.fact118 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact198 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic96 _ _ _ Shared01.fact140 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact199 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact134 Shared01.fact125 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact200 : CompletelyNormalSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact108 Shared01.fact113 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact201 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic96 _ _ _ Shared01.fact138 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact203 : ZeroDimensionalSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact146 Shared01.fact114 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact204 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic91 _ _ _ Shared02.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact205 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact206 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared02.fact106 Shared01.fact112 Shared01.fact139 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact207 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact208 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact209 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic91 _ _ _ Shared02.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact210 : TotallyDisconnectedSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact136 Shared01.fact144 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact211 : ¬(DiscreteTopology (sp5)) :=
  propLogic91 _ _ _ Shared02.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact212 : ¬(PreconnectedSpace (sp5)) :=
  propLogic26 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact213 : CompactSpace (sp5) :=
  propLogic92 _ _ _ Shared02.fact106 Shared01.fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact214 : T2Space (sp5) :=
  propLogic92 _ _ _ Shared02.fact124 Shared01.fact116 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h453 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h452 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic51 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared02.fact110 Shared02.fact107 Shared02.fact111 h453
  exact h452
private theorem fact216 : ¬(Finite (sp0)) :=
  have _h455 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h456 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact24 («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact217 : ¬(Countable (sp0)) :=
  have _h459 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h460 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact218 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic25 _ _ _ Shared01.fact5 Shared01.fact85 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact219 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic25 _ _ _ Shared01.fact37 Shared01.fact107 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact220 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h467 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h468 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact221 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h471 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact222 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h474 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact223 : FirstCountableTopology (sp0) :=
  propLogic25 _ _ _ Shared01.fact4 Shared01.fact84 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact224 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp0)))
private theorem fact225 : SequentialSpace (sp0) :=
  propLogic65 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 Shared01.fact93 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact226 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic67 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 Shared01.fact94 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact227 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact228 : SeqCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared01.fact22 Shared01.fact106 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact229 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h489 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h490 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic73 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact230 : T2Space (sp0) :=
  propLogic25 _ _ _ Shared01.fact3 Shared01.fact83 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact231 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic2 _ _ _ fact230 fact228 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact232 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h497 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact233 : T1Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ Shared01.fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact234 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
private theorem fact235 : ¬(DiscreteTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact236 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic104 _ _ _ _ _ _ _ _ _ Shared01.fact35 fact233 Shared01.fact84 fact235 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact237 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact230 fact236 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact238 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h508 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h509 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic74 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h512 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h513 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact240 : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
private theorem fact241 : ZeroDimensionalSpace (sp0) :=
  propLogic25 _ _ _ Shared01.fact8 fact240 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact242 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h518 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact243 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h521 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h522 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic74 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact244 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h525 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h526 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic75 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact245 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h529 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h530 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact246 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h533 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h534 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic62 _ _ _ Shared01.fact97 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact247 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared01.fact1 Shared01.fact90 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact248 : ¬(PreconnectedSpace (sp0)) :=
  have _h539 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h540 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact249 : CompactSpace (sp0) :=
  propLogic25 _ _ _ Shared01.fact2 Shared01.fact82 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact250 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic8 _ _ _ Shared01.fact83 Shared01.fact97 (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact251 : ¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic19 _ _ _ _ Shared01.fact82 Shared01.fact83 fact234 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact252 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic31 _ _ _ Shared01.fact92 fact235 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact253 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic36 _ _ _ fact233 fact252 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
private theorem fact254 : ¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic26 _ _ _ Shared01.fact83 fact252 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact255 : ¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic6 _ _ _ _ _ Shared01.fact82 Shared01.fact83 fact250 Shared01.fact89 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := by
  have h557 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FirstCountableCorsonNonEberlein.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
  have h556 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) Shared01.fact90 Shared01.fact103 h557
  exact h556
private theorem fact257 : Cardinal.mk Bool < Cardinal.continuum :=
  propLogic0 _ _ Shared00.fact77 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Bool)))
private theorem fact258 : Cardinal.mk Bool ≤ Cardinal.continuum :=
  propLogic0 _ _ fact257 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Bool)) (h1 := h1))
private theorem fact259 : ∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ Shared00.fact86 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Bool)))
private theorem fact260 : FrechetUrysohnSpace Bool :=
  propLogic1 _ _ Shared00.fact84 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
private theorem fact261 : SequentialSpace Bool :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
private theorem fact262 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic0 _ _ Shared00.fact83 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
private theorem fact263 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h574 : (DiscreteTopology Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Bool
      intro h1 h2
      let : DiscreteTopology Bool := h1
      let : Countable Bool := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h573 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic38 (Countable Bool) (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) Shared00.fact69 Shared00.fact77 h574
    exact h573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : TopologyByExample.RadialSpace Bool := by
  first
  | infer_instance
  |
    have h575 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (TopologyByExample.RadialSpace Bool) := by
      clear * - 
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Bool)
    have h572 : TopologyByExample.RadialSpace Bool := propLogic1 (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (TopologyByExample.RadialSpace Bool) fact264 h575
    exact h572
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat Bool) :=
  propLogic2 _ _ _ Shared00.fact88 Shared00.fact87 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Bool)))
private theorem fact267 : PerfectlyNormalSpace Bool :=
  propLogic1 _ _ Shared00.fact74 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
private theorem fact268 : TopologyByExample.HereditarilyParacompactSpace Bool :=
  propLogic0 _ _ Shared00.fact74 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Bool)))
private theorem fact269 : CompletelyNormalSpace Bool :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
private theorem fact270 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ Shared00.fact69 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
private theorem fact271 : ¬(SecondCountableTopology (sp7)) :=
  propLogic79 _ _ Shared02.fact111 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact272 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact273 : FirstCountableTopology (sp7) :=
  propLogic80 _ _ Shared02.fact120 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact274 : ¬(Countable (sp7)) :=
  propLogic35 _ _ _ fact273 fact271 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp7)))
private theorem fact275 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic80 _ _ Shared02.fact104 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact276 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic80 _ _ Shared02.fact145 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact277 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic79 _ _ Shared02.fact112 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact278 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic80 _ _ Shared02.fact110 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact279 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic80 _ _ Shared02.fact115 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
private theorem fact280 : FrechetUrysohnSpace (sp7) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact281 : SequentialSpace (sp7) :=
  propLogic80 _ _ Shared02.fact130 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)))
private theorem fact282 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic161 _ _ _ _ Shared02.fact106 Shared02.fact124 Shared02.fact117 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
private theorem fact283 : TopologyByExample.RadialSpace (sp7) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact284 : SeqCompactSpace (sp7) :=
  propLogic80 _ _ Shared02.fact144 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic7 _ _ _ fact284 fact272 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp7)) (h2 := h2))
private theorem fact286 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic90 _ _ Shared02.fact109 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact287 : PerfectlyNormalSpace (sp7) :=
  propLogic80 _ _ Shared02.fact139 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact288 : LindelofSpace (sp7) :=
  propLogic80 _ _ Shared02.fact135 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact289 : HereditarilyLindelofSpace (sp7) :=
  propLogic25 _ _ _ fact288 fact287 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp7)))
private theorem fact290 : RegularSpace (sp7) :=
  propLogic1 _ _ Shared02.fact142 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact291 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic21 _ _ _ fact289 fact290 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp7)))
private theorem fact292 : CompletelyNormalSpace (sp7) :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp7)))
private theorem fact293 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic80 _ _ Shared02.fact116 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact294 : CountablyCompactSpace (sp7) :=
  propLogic80 _ _ Shared02.fact118 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact295 : CompactSpace (sp7) :=
  propLogic143 _ _ _ fact288 fact294 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp7)))
private theorem fact296 : T2Space (sp7) :=
  propLogic1 _ _ Shared02.fact124 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic37 _ _ _ _ _ fact295 fact296 fact273 fact274 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp7)))
private theorem fact298 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic93 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact299 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact300 : ¬(IndiscreteTopology (sp7)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic11 _ _ _ fact299 fact300 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact302 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic79 _ _ Shared02.fact137 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact303 : ¬(PreirreducibleSpace (sp7)) :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp7)))
private theorem fact304 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic5 _ _ _ fact299 fact303 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp7)))
private theorem fact305 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic6 _ _ _ _ _ fact295 fact296 fact272 fact286 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp7)) (h4 := h4))
private theorem fact306 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic79 _ _ Shared02.fact125 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact307 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic79 _ _ Shared02.fact121 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact308 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic90 _ _ Shared02.fact122 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact309 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic90 _ _ Shared02.fact113 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact310 : ¬(SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ Shared01.fact99 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact311 : ¬(SecondCountableTopology (sp1)) :=
  propLogic79 _ _ fact310 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact312 : ¬(Finite (sp1)) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact313 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic90 _ _ Shared01.fact99 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact314 : ¬(Countable (sp1)) :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact315 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic80 _ _ Shared01.fact85 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact316 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic80 _ _ Shared01.fact107 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact317 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic79 _ _ Shared01.fact103 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact318 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 _ _ Shared01.fact91 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact319 : FirstCountableTopology (sp1) :=
  propLogic80 _ _ Shared01.fact84 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact320 : FrechetUrysohnSpace (sp1) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp1)))
private theorem fact321 : SequentialSpace (sp1) :=
  propLogic80 _ _ Shared01.fact93 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact322 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic161 _ _ _ _ Shared01.fact82 Shared01.fact83 Shared01.fact94 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact323 : TopologyByExample.RadialSpace (sp1) :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact324 : SeqCompactSpace (sp1) :=
  propLogic80 _ _ Shared01.fact106 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact325 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h695 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic93 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact326 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic90 _ _ Shared01.fact89 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact327 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic90 _ _ Shared01.fact104 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact328 : T2Space (sp1) :=
  propLogic1 _ _ Shared01.fact83 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact329 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic70 _ _ Shared01.fact104 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact330 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic8 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact331 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic90 _ _ Shared01.fact100 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact332 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h710 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h713 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact334 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h717 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact335 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp1)))
private theorem fact336 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic79 _ _ fact250 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact337 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic79 _ _ Shared01.fact96 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact338 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic90 _ _ Shared01.fact97 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact339 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic80 _ _ Shared01.fact90 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact340 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic93 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact341 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact342 : CompactSpace (sp1) :=
  have _h733 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic1 _ _ Shared01.fact82 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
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
theorem witness39 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact30, fact31, fact33, fact35, fact36, fact38, fact40, fact42, fact46, fact51, fact56, fact58, fact61, fact62, fact65, fact67, fact72, fact73, fact75, fact76, fact79, fact80, fact81, fact84, fact85, fact86, fact87, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false fact30) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_true fact46) (dec_true fact51) (dec_true fact56) (dec_true fact58) (dec_true fact61) (dec_true fact62) (dec_false fact65) (dec_false fact67) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact93, fact94⟩, realises39⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact95, fact96, fact100, fact103, fact104, fact106, fact108, fact110, fact113, fact115, fact117, fact119, fact121, fact122, fact125, fact127, fact130, fact131, fact133, fact134, fact136, fact137, fact138, fact141, fact142, fact143, fact144, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false fact95) (dec_false fact96) (dec_true fact100) (dec_true fact103) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_true fact113) (dec_true fact115) (dec_true fact117) (dec_true fact119) (dec_true fact121) (dec_true fact122) (dec_false fact125) (dec_false fact127) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact149, fact150⟩, realises40⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact181, fact182⟩, realises56⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact213, fact214⟩, realises57⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨Shared02.fact125, Shared02.fact114, Shared02.fact104, Shared02.fact145, Shared02.fact112, Shared02.fact110, Shared02.fact115, Shared02.fact120, Shared02.fact128, Shared02.fact130, Shared02.fact117, Shared02.fact140, Shared02.fact144, Shared02.fact132, Shared02.fact109, Shared02.fact139, Shared02.fact134, Shared02.fact108, Shared02.fact116, Shared02.fact143, Shared02.fact146, Shared02.fact127, Shared02.fact126, Shared02.fact107, Shared02.fact121, Shared02.fact122, Shared02.fact113, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false Shared02.fact125) (dec_false Shared02.fact114) (dec_true Shared02.fact104) (dec_true Shared02.fact145) (dec_false Shared02.fact112) (dec_true Shared02.fact110) (dec_true Shared02.fact115) (dec_true Shared02.fact120) (dec_true Shared02.fact128) (dec_true Shared02.fact130) (dec_true Shared02.fact117) (dec_true Shared02.fact140) (dec_true Shared02.fact144) (dec_true Shared02.fact132) (dec_false Shared02.fact109) (dec_true Shared02.fact139) (dec_true Shared02.fact134) (dec_true Shared02.fact108) (dec_true Shared02.fact116) (dec_false Shared02.fact143) (dec_true Shared02.fact146) (dec_false Shared02.fact127) (dec_false Shared02.fact126) (dec_true Shared02.fact107) (dec_false Shared02.fact121) (dec_false Shared02.fact122) (dec_false Shared02.fact113) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨Shared02.fact106, Shared02.fact124⟩, realises90⟩
-- 0011000111111100000010000010: product(alexandroff-duplicate-cantor, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact231, fact232, fact237, fact236, fact238, fact239, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  Core.mk_realises 68173708 (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_false fact231) (dec_false fact232) (dec_false fact237) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact249, fact230⟩, realises105⟩
-- 0011000111111100110010000010: first-countable-corson-non-eberlein
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) := ⟨fact250, fact251, Shared01.fact85, Shared01.fact107, Shared01.fact103, Shared01.fact99, Shared01.fact91, Shared01.fact84, Shared01.fact92, Shared01.fact93, Shared01.fact94, Shared01.fact105, Shared01.fact106, fact253, Shared01.fact89, Shared01.fact104, Shared01.fact86, Shared01.fact87, Shared01.fact100, fact234, fact240, fact254, fact255, fact256, Shared01.fact96, Shared01.fact97, Shared01.fact90, Shared01.fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow (TopologyByExample.FirstCountableCorsonNonEberlein.Space) = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  Core.mk_realises 68370316 (dec_false fact250) (dec_false fact251) (dec_true Shared01.fact85) (dec_true Shared01.fact107) (dec_false Shared01.fact103) (dec_false Shared01.fact99) (dec_false Shared01.fact91) (dec_true Shared01.fact84) (dec_true Shared01.fact92) (dec_true Shared01.fact93) (dec_true Shared01.fact94) (dec_true Shared01.fact105) (dec_true Shared01.fact106) (dec_true fact253) (dec_false Shared01.fact89) (dec_false Shared01.fact104) (dec_true Shared01.fact86) (dec_true Shared01.fact87) (dec_false Shared01.fact100) (dec_false fact234) (dec_true fact240) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false Shared01.fact96) (dec_false Shared01.fact97) (dec_true Shared01.fact90) (dec_false Shared01.fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FirstCountableCorsonNonEberlein.Space), inferInstance, ⟨Shared01.fact82, Shared01.fact83⟩, realises108⟩
-- 1111111111111001111111111110: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (Finite Bool) ∧ (Countable Bool) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Bool) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.SeparableSpace Bool) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (SequentialSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) ∧ (TopologyByExample.RadialSpace Bool) ∧ (SeqCompactSpace Bool) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat Bool)) ∧ (PerfectlyNormalSpace Bool) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool) ∧ (CompletelyNormalSpace Bool) ∧ (TopologyByExample.HereditarilySeparableSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (ExtremallyDisconnected Bool) ∧ (TopologyByExample.FSpace Bool) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Bool) ∧ (TopologyByExample.EberleinCompactSpace Bool) ∧ (TopologyByExample.CorsonCompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) := ⟨Shared00.fact67, Shared00.fact77, fact258, Shared00.fact91, Shared00.fact74, Shared00.fact86, fact259, Shared00.fact84, fact260, fact261, fact263, fact265, Shared00.fact87, Shared00.fact85, fact266, fact267, fact268, fact269, fact262, fact270, Shared00.fact70, Shared00.fact81, Shared00.fact82, fact264, Shared00.fact79, Shared00.fact75, Shared00.fact76, Shared00.fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow (Bool) = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  Core.mk_realises 134193151 (dec_true Shared00.fact67) (dec_true Shared00.fact77) (dec_true fact258) (dec_true Shared00.fact91) (dec_true Shared00.fact74) (dec_true Shared00.fact86) (dec_true fact259) (dec_true Shared00.fact84) (dec_true fact260) (dec_true fact261) (dec_true fact263) (dec_true fact265) (dec_true Shared00.fact87) (dec_false Shared00.fact85) (dec_false fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269) (dec_true fact262) (dec_true fact270) (dec_true Shared00.fact70) (dec_true Shared00.fact81) (dec_true Shared00.fact82) (dec_true fact264) (dec_true Shared00.fact79) (dec_true Shared00.fact75) (dec_true Shared00.fact76) (dec_false Shared00.fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared00.fact68, Shared00.fact88⟩, realises129⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact273, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact291, fact292, fact293, fact297, fact301, fact304, fact305, fact306, fact307, fact308, fact309, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false fact272) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_true fact273) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_false fact297) (dec_false fact301) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact295, fact296⟩, realises158⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨fact312, fact314, fact315, fact316, fact317, fact313, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact330, fact329, fact331, fact332, fact333, fact335, fact334, fact336, fact337, fact338, fact339, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false fact312) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact313) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact330) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact342, fact328⟩, realises169⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
