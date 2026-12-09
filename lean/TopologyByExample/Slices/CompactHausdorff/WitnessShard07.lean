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
private theorem fact0 : ¬(Finite (sp2)) :=
  propLogic82 _ _ _ Shared01.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h6 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact106 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic87 _ _ _ fact1 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact3 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact4 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h12 : Nonempty (ℕ → Bool) := inferInstance
  have _h13 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact93 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact6 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h18 : Nonempty (ℕ → Bool) := inferInstance
  have _h19 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact92 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic87 _ _ _ fact6 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact8 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact9 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h26 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact109 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact10 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ fact9 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact11 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h31 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact119 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp2)) :=
  propLogic87 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact13 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared01.fact156 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact14 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact13 Shared00.fact89 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact16 : FrechetUrysohnSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact128 fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact17 : CompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact148 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact18 : T2Space (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact168 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact19 : FirstCountableTopology (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact164 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact20 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ fact17 fact18 fact19 Shared00.fact110 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact21 : SequentialSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact130 fact20 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact22 : SecondCountableTopology (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact163 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact23 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact24 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact25 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic163 _ _ _ _ _ _ _ fact17 fact18 fact24 Shared00.fact111 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact117 fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact27 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact28 : TopologyByExample.RadialSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact140 fact27 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact29 : SeqCompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact30 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact29 Shared00.fact108 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact31 : SeqCompactSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact144 fact30 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact32 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic89 _ _ _ Shared01.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact33 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact18 Shared00.fact91 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic37 _ _ _ fact33 fact30 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact35 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic90 _ _ _ Shared01.fact109 fact34 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact36 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h82 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact123 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic87 _ _ _ fact36 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact38 : T1Space (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact169 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact39 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic115 _ _ Shared01.fact152 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact40 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic116 _ _ _ _ _ _ _ _ _ Shared00.fact123 fact38 fact19 fact39 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic1 _ _ _ fact33 fact40 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact42 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic87 _ _ _ fact41 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact43 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic87 _ _ _ fact40 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact44 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h99 : Nonempty (ℕ → Bool) := inferInstance
  have _h100 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic147 _ _ _ Shared00.fact120 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic87 _ _ _ fact44 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact47 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact150 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact48 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact47 Shared00.fact98 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ZeroDimensionalSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact146 fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact50 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic82 _ _ _ Shared01.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact51 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact52 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact17 Shared00.fact90 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h119 : Nonempty (ℕ → Bool) := inferInstance
  have _h120 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic154 _ _ _ _ _ Shared00.fact90 Shared00.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact54 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared01.fact106 fact52 fact53 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact55 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact56 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact57 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact58 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact170 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact59 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact58 Shared00.fact125 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact60 : TotallyDisconnectedSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact136 fact59 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact61 : ¬(DiscreteTopology (sp2)) :=
  propLogic82 _ _ _ Shared01.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact62 : ¬(PreconnectedSpace (sp2)) :=
  propLogic23 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact63 : CompactSpace (sp2) :=
  propLogic83 _ _ _ Shared01.fact106 fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact64 : T2Space (sp2) :=
  propLogic83 _ _ _ Shared01.fact124 fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact65 : ¬(Finite (sp4)) :=
  propLogic64 _ _ _ Shared01.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact68 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared00.fact93 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic62 _ _ _ Shared00.fact92 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared00.fact109 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72 : ¬(FirstCountableTopology (sp4)) :=
  propLogic62 _ _ _ Shared00.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : FrechetUrysohnSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact128 Shared00.fact104 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact74 : SequentialSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact130 Shared00.fact110 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact75 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact117 Shared00.fact111 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact76 : TopologyByExample.RadialSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact140 Shared00.fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact77 : SeqCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact144 Shared00.fact108 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact78 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic94 _ _ _ Shared01.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic69 _ _ _ Shared01.fact109 Shared00.fact103 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact80 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact123 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact81 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact134 Shared00.fact94 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact82 : CompletelyNormalSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact108 Shared00.fact95 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact83 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact120 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact85 : ZeroDimensionalSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact146 Shared00.fact98 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact86 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic64 _ _ _ Shared01.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic71 _ _ _ _ _ Shared01.fact106 Shared00.fact90 Shared00.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : TotallyDisconnectedSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact136 Shared00.fact125 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : ¬(DiscreteTopology (sp4)) :=
  propLogic64 _ _ _ Shared01.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : ¬(PreconnectedSpace (sp4)) :=
  propLogic23 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact95 : CompactSpace (sp4) :=
  propLogic66 _ _ _ Shared01.fact106 Shared00.fact90 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : T2Space (sp4) :=
  propLogic66 _ _ _ Shared01.fact124 Shared00.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : ¬(Finite (sp6)) :=
  propLogic82 _ _ _ Shared00.fact16 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact98 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact23 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact99 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact100 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic82 _ _ _ Shared00.fact1 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact101 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic83 _ _ _ Shared00.fact5 Shared01.fact171 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact103 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared00.fact7 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact104 : ¬(FirstCountableTopology (sp6)) :=
  propLogic82 _ _ _ Shared00.fact17 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact105 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact20 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact106 : ¬(SequentialSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact30 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact8 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact19 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact109 : ¬(SeqCompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact18 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp6)) :=
  propLogic90 _ _ _ Shared00.fact21 Shared01.fact165 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact111 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic89 _ _ _ Shared00.fact0 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact112 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact28 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact22 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact114 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact3 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact24 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact29 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact118 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic82 _ _ _ Shared00.fact13 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact12 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact120 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic93 _ _ _ _ _ Shared00.fact2 Shared01.fact148 Shared00.fact26 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact121 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact10 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact122 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact11 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact123 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared00.fact6 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact124 : ¬(PreconnectedSpace (sp6)) :=
  have _h262 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h264 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h264
  have _h263 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h264
    exact (inferInstance))
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact125 : CompactSpace (sp6) :=
  propLogic83 _ _ _ Shared00.fact2 Shared01.fact148 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact126 : T2Space (sp6) :=
  propLogic83 _ _ _ Shared00.fact14 Shared01.fact168 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact127 : ¬(Finite (sp3)) :=
  propLogic82 _ _ _ Shared01.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact128 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h275 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact110 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact129 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic87 _ _ _ fact128 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact130 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact131 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact132 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic6 _ _ fact131 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact133 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic145 _ _ _ fact132 Shared02.fact85 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact134 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic83 _ _ _ Shared01.fact104 fact133 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic3 _ _ Shared01.fact171 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact135 Shared02.fact118 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact137 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic83 _ _ _ Shared01.fact145 fact136 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact138 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact139 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h295 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact97 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact140 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ fact139 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact141 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h300 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact95 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact142 : ¬(FirstCountableTopology (sp3)) :=
  propLogic87 _ _ _ fact141 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact143 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact13 Shared02.fact94 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact144 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact145 : FrechetUrysohnSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact128 fact144 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact146 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic161 _ _ _ _ _ _ _ _ _ fact17 fact18 fact19 Shared02.fact100 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact147 : SequentialSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact130 fact146 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact148 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic163 _ _ _ _ _ _ _ fact17 fact18 fact24 Shared02.fact101 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact149 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact117 fact148 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact150 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact151 : TopologyByExample.RadialSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact140 fact150 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact152 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact29 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact153 : SeqCompactSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact144 fact152 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact154 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic89 _ _ _ Shared01.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact155 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact18 Shared02.fact90 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact156 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic37 _ _ _ fact155 fact152 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact157 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic90 _ _ _ Shared01.fact109 fact156 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact158 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h335 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact113 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact159 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic87 _ _ _ fact158 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact160 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic116 _ _ _ _ _ _ _ _ _ Shared02.fact113 fact38 fact19 fact39 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact161 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic1 _ _ _ fact155 fact160 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact162 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic87 _ _ _ fact161 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact163 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic87 _ _ _ fact160 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact164 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h348 : Nonempty (ℕ → Bool) := inferInstance
  have _h349 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic147 _ _ _ Shared02.fact111 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact165 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic87 _ _ _ fact164 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact166 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact167 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact47 Shared02.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact168 : ZeroDimensionalSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact146 fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact169 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic82 _ _ _ Shared01.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact170 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact171 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact17 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact172 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h366 : Nonempty (ℕ → Bool) := inferInstance
  have _h367 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic154 _ _ _ _ _ Shared02.fact86 Shared02.fact112 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact173 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared01.fact106 fact171 fact172 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact174 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact175 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact176 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact177 : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact58 Shared02.fact117 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact178 : TotallyDisconnectedSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact136 fact177 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact179 : ¬(DiscreteTopology (sp3)) :=
  propLogic82 _ _ _ Shared01.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact180 : ¬(PreconnectedSpace (sp3)) :=
  propLogic23 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact181 : CompactSpace (sp3) :=
  propLogic83 _ _ _ Shared01.fact106 fact171 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact182 : T2Space (sp3) :=
  propLogic83 _ _ _ Shared01.fact124 fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact183 : ¬(Finite (sp5)) :=
  propLogic82 _ _ _ Shared01.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact184 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact185 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact186 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic83 _ _ _ Shared01.fact104 Shared02.fact85 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact187 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic83 _ _ _ Shared01.fact145 Shared02.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact189 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared02.fact97 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact190 : ¬(FirstCountableTopology (sp5)) :=
  propLogic87 _ _ _ Shared02.fact95 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact191 : FrechetUrysohnSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact128 Shared02.fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact192 : SequentialSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact130 Shared02.fact100 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact193 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact117 Shared02.fact101 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact194 : TopologyByExample.RadialSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact140 Shared02.fact114 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact195 : SeqCompactSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact144 Shared02.fact91 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact196 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic89 _ _ _ Shared01.fact132 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact197 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic90 _ _ _ Shared01.fact109 Shared02.fact92 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact198 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact113 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact199 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact134 Shared02.fact98 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact200 : CompletelyNormalSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact108 Shared02.fact87 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact201 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact203 : ZeroDimensionalSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact146 Shared02.fact88 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact204 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic82 _ _ _ Shared01.fact127 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact205 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact126 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact206 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared01.fact106 Shared02.fact86 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact207 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact208 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact122 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact209 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic82 _ _ _ Shared01.fact113 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact210 : TotallyDisconnectedSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact136 Shared02.fact117 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact211 : ¬(DiscreteTopology (sp5)) :=
  propLogic82 _ _ _ Shared01.fact119 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact212 : ¬(PreconnectedSpace (sp5)) :=
  propLogic23 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact213 : CompactSpace (sp5) :=
  propLogic83 _ _ _ Shared01.fact106 Shared02.fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact214 : T2Space (sp5) :=
  propLogic83 _ _ _ Shared01.fact124 Shared02.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact215 : ¬(SecondCountableTopology (sp1)) :=
  propLogic108 _ _ Shared00.fact85 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact216 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact217 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact78 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact218 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact219 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic105 _ _ Shared00.fact64 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact220 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic105 _ _ Shared00.fact87 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact221 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic108 _ _ Shared00.fact82 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact222 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic107 _ _ Shared00.fact70 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact223 : FirstCountableTopology (sp1) :=
  propLogic105 _ _ Shared00.fact63 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact224 : FrechetUrysohnSpace (sp1) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp1)))
private theorem fact225 : SequentialSpace (sp1) :=
  propLogic105 _ _ Shared00.fact72 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact226 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic155 _ _ _ _ Shared00.fact61 Shared00.fact62 Shared00.fact73 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact227 : TopologyByExample.RadialSpace (sp1) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact228 : SeqCompactSpace (sp1) :=
  propLogic105 _ _ Shared00.fact86 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact229 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h481 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic84 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact230 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic107 _ _ Shared00.fact68 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact231 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact83 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact232 : T2Space (sp1) :=
  propLogic3 _ _ Shared00.fact62 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact233 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic70 _ _ Shared00.fact83 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact234 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic1 _ _ _ fact232 fact233 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact235 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact79 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h496 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h499 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact238 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h503 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact239 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp1)))
private theorem fact240 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic1 _ _ _ Shared00.fact62 Shared00.fact76 (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact241 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic108 _ _ fact240 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact242 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic108 _ _ Shared00.fact75 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact243 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact76 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact244 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic105 _ _ Shared00.fact69 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact245 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact246 : PreconnectedSpace (sp1) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact247 : CompactSpace (sp1) :=
  have _h521 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic3 _ _ Shared00.fact61 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact248 : ¬(SecondCountableTopology (sp0)) :=
  have _h525 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared03.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact249 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact248 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact250 : ¬(Countable (sp0)) :=
  have _h529 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h530 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared03.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact251 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic16 _ _ _ Shared03.fact5 Shared00.fact64 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact252 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic16 _ _ _ Shared03.fact37 Shared00.fact87 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact253 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h537 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h538 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared03.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact254 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h541 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared03.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact255 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h544 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared03.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact256 : FirstCountableTopology (sp0) :=
  propLogic16 _ _ _ Shared03.fact4 Shared00.fact63 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact257 : FrechetUrysohnSpace (sp0) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp0)))
private theorem fact258 : SequentialSpace (sp0) :=
  propLogic65 _ _ _ _ _ _ _ _ _ Shared03.fact2 Shared03.fact3 Shared03.fact4 Shared00.fact72 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact259 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic67 _ _ _ _ _ _ _ Shared03.fact2 Shared03.fact3 Shared03.fact19 Shared00.fact73 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact260 : TopologyByExample.RadialSpace (sp0) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact261 : SeqCompactSpace (sp0) :=
  propLogic16 _ _ _ Shared03.fact22 Shared00.fact86 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact262 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h559 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h560 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic94 _ _ _ Shared03.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact263 : T2Space (sp0) :=
  propLogic16 _ _ _ Shared03.fact3 Shared00.fact62 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact264 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic37 _ _ _ fact263 fact261 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact265 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h567 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared03.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact266 : T1Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic6 _ _ Shared00.fact62 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
private theorem fact268 : ¬(DiscreteTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact269 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic121 _ _ _ _ _ _ _ _ _ Shared03.fact35 fact266 Shared00.fact63 fact268 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact270 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact263 fact269 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact271 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h578 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h579 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic95 _ _ _ Shared03.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h582 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h583 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared03.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact273 : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
private theorem fact274 : ZeroDimensionalSpace (sp0) :=
  propLogic16 _ _ _ Shared03.fact8 fact273 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact275 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h588 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared03.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact276 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h591 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h592 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic95 _ _ _ Shared03.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact277 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h595 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h596 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ _ _ Shared03.fact2 Shared03.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact278 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h599 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h600 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared03.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact279 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h603 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h604 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic62 _ _ _ Shared00.fact76 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact280 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic16 _ _ _ Shared03.fact1 Shared00.fact69 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact281 : ¬(PreconnectedSpace (sp0)) :=
  have _h609 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h610 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic64 _ _ _ Shared03.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact282 : CompactSpace (sp0) :=
  propLogic16 _ _ _ Shared03.fact2 Shared00.fact61 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact283 : ¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic11 _ _ _ _ Shared00.fact61 Shared00.fact62 fact267 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact284 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic27 _ _ _ Shared00.fact71 fact268 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic34 _ _ _ fact266 fact284 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
private theorem fact286 : ¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic23 _ _ _ Shared00.fact62 fact284 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact287 : ¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic33 _ _ _ _ _ Shared00.fact61 Shared00.fact62 fact240 Shared00.fact68 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := by
  have h625 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FirstCountableCorsonNonEberlein.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
  have h624 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := propLogic36 (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) Shared00.fact69 Shared00.fact82 h625
  exact h624
private theorem fact289 : ¬(SecondCountableTopology (sp7)) :=
  propLogic108 _ _ Shared01.fact111 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact290 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact291 : FirstCountableTopology (sp7) :=
  propLogic105 _ _ Shared01.fact120 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact292 : ¬(Countable (sp7)) :=
  propLogic32 _ _ _ fact291 fact289 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp7)))
private theorem fact293 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic105 _ _ Shared01.fact104 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact294 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic105 _ _ Shared01.fact145 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact295 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic108 _ _ Shared01.fact112 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact296 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic105 _ _ Shared01.fact110 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact297 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic105 _ _ Shared01.fact115 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
private theorem fact298 : FrechetUrysohnSpace (sp7) :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact299 : SequentialSpace (sp7) :=
  propLogic105 _ _ Shared01.fact130 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)))
private theorem fact300 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic155 _ _ _ _ Shared01.fact106 Shared01.fact124 Shared01.fact117 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
private theorem fact301 : TopologyByExample.RadialSpace (sp7) :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact302 : SeqCompactSpace (sp7) :=
  propLogic105 _ _ Shared01.fact144 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic28 _ _ _ fact302 fact290 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp7)) (h2 := h2))
private theorem fact304 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic107 _ _ Shared01.fact109 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact305 : PerfectlyNormalSpace (sp7) :=
  propLogic105 _ _ Shared01.fact139 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact306 : LindelofSpace (sp7) :=
  propLogic105 _ _ Shared01.fact135 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact307 : HereditarilyLindelofSpace (sp7) :=
  propLogic16 _ _ _ fact306 fact305 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp7)))
private theorem fact308 : RegularSpace (sp7) :=
  propLogic3 _ _ Shared01.fact142 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact309 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic39 _ _ _ fact307 fact308 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp7)))
private theorem fact310 : CompletelyNormalSpace (sp7) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp7)))
private theorem fact311 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic105 _ _ Shared01.fact116 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact312 : CountablyCompactSpace (sp7) :=
  propLogic105 _ _ Shared01.fact118 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact313 : CompactSpace (sp7) :=
  propLogic145 _ _ _ fact306 fact312 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp7)))
private theorem fact314 : T2Space (sp7) :=
  propLogic3 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic35 _ _ _ _ _ fact313 fact314 fact291 fact292 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp7)))
private theorem fact316 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact317 : PreconnectedSpace (sp7) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact318 : ¬(IndiscreteTopology (sp7)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact319 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic10 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact320 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic108 _ _ Shared01.fact137 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact321 : ¬(PreirreducibleSpace (sp7)) :=
  propLogic5 _ _ fact320 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp7)))
private theorem fact322 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic12 _ _ _ fact317 fact321 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp7)))
private theorem fact323 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic33 _ _ _ _ _ fact313 fact314 fact290 fact304 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp7)) (h4 := h4))
private theorem fact324 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic108 _ _ Shared01.fact125 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact325 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic108 _ _ Shared01.fact121 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact326 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic107 _ _ Shared01.fact122 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact327 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic107 _ _ Shared01.fact113 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h705 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h704 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic153 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared01.fact110 Shared01.fact107 Shared01.fact111 h705
  exact h704
private theorem fact329 : Cardinal.mk Bool < Cardinal.continuum :=
  propLogic6 _ _ Shared01.fact157 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Bool)))
private theorem fact330 : Cardinal.mk Bool ≤ Cardinal.continuum :=
  propLogic6 _ _ fact329 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Bool)) (h1 := h1))
private theorem fact331 : ∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ Shared01.fact166 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Bool)))
private theorem fact332 : FrechetUrysohnSpace Bool :=
  propLogic3 _ _ Shared01.fact164 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
private theorem fact333 : SequentialSpace Bool :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
private theorem fact334 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic6 _ _ Shared01.fact163 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
private theorem fact335 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h722 : (DiscreteTopology Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Bool
      intro h1 h2
      let : DiscreteTopology Bool := h1
      let : Countable Bool := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h721 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic19 (Countable Bool) (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) Shared01.fact149 Shared01.fact157 h722
    exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.RadialSpace Bool := by
  first
  | infer_instance
  |
    have h723 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (TopologyByExample.RadialSpace Bool) := by
      clear * - 
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Bool)
    have h720 : TopologyByExample.RadialSpace Bool := propLogic3 (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (TopologyByExample.RadialSpace Bool) fact336 h723
    exact h720
private theorem fact338 : ¬(TopologyByExample.ContainsBetaNat Bool) :=
  propLogic37 _ _ _ Shared01.fact168 Shared01.fact167 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Bool)))
private theorem fact339 : PerfectlyNormalSpace Bool :=
  propLogic3 _ _ Shared01.fact154 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
private theorem fact340 : TopologyByExample.HereditarilyParacompactSpace Bool :=
  propLogic6 _ _ Shared01.fact154 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Bool)))
private theorem fact341 : CompletelyNormalSpace Bool :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
private theorem fact342 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ Shared01.fact149 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
-- 0000000011111100000010000000: sum(double-arrow, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact0, fact3, fact5, fact7, fact8, fact2, fact10, fact12, fact16, fact21, fact26, fact28, fact31, fact32, fact35, fact37, fact42, fact43, fact45, fact46, fact49, fact50, fact51, fact54, fact55, fact56, fact57, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false fact0) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact2) (dec_false fact10) (dec_false fact12) (dec_true fact16) (dec_true fact21) (dec_true fact26) (dec_true fact28) (dec_true fact31) (dec_true fact32) (dec_false fact35) (dec_false fact37) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact63, fact64⟩, realises36⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact65, fact67, fact68, fact69, fact70, fact66, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact66) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact95, fact96⟩, realises46⟩
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨fact97, fact99, fact100, fact101, fact102, fact98, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact98) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨fact125, fact126⟩, realises58⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact127, fact130, fact134, fact137, fact138, fact129, fact140, fact142, fact145, fact147, fact149, fact151, fact153, fact154, fact157, fact159, fact162, fact163, fact165, fact166, fact168, fact169, fact170, fact173, fact174, fact175, fact176, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false fact127) (dec_false fact130) (dec_true fact134) (dec_true fact137) (dec_false fact138) (dec_false fact129) (dec_false fact140) (dec_false fact142) (dec_true fact145) (dec_true fact147) (dec_true fact149) (dec_true fact151) (dec_true fact153) (dec_true fact154) (dec_false fact157) (dec_false fact159) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact181, fact182⟩, realises118⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact183, fact185, fact186, fact187, fact188, fact184, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false fact183) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_false fact184) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact213, fact214⟩, realises128⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨fact216, fact218, fact219, fact220, fact221, fact217, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact234, fact233, fact235, fact236, fact237, fact239, fact238, fact241, fact242, fact243, fact244, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false fact216) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact217) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact234) (dec_false fact233) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact239) (dec_false fact238) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact247, fact232⟩, realises135⟩
-- 0011000111111100000010000010: product(alexandroff-duplicate-cantor, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact264, fact265, fact270, fact269, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  Core.mk_realises 68173708 (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_false fact264) (dec_false fact265) (dec_false fact270) (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact282, fact263⟩, realises139⟩
-- 0011000111111100110010000010: first-countable-corson-non-eberlein
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) := ⟨fact240, fact283, Shared00.fact64, Shared00.fact87, Shared00.fact82, Shared00.fact78, Shared00.fact70, Shared00.fact63, Shared00.fact71, Shared00.fact72, Shared00.fact73, Shared00.fact84, Shared00.fact86, fact285, Shared00.fact68, Shared00.fact83, Shared00.fact65, Shared00.fact66, Shared00.fact79, fact267, fact273, fact286, fact287, fact288, Shared00.fact75, Shared00.fact76, Shared00.fact69, Shared00.fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.FirstCountableCorsonNonEberlein.Space) = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  Core.mk_realises 68370316 (dec_false fact240) (dec_false fact283) (dec_true Shared00.fact64) (dec_true Shared00.fact87) (dec_false Shared00.fact82) (dec_false Shared00.fact78) (dec_false Shared00.fact70) (dec_true Shared00.fact63) (dec_true Shared00.fact71) (dec_true Shared00.fact72) (dec_true Shared00.fact73) (dec_true Shared00.fact84) (dec_true Shared00.fact86) (dec_true fact285) (dec_false Shared00.fact68) (dec_false Shared00.fact83) (dec_true Shared00.fact65) (dec_true Shared00.fact66) (dec_false Shared00.fact79) (dec_false fact267) (dec_true fact273) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false Shared00.fact75) (dec_false Shared00.fact76) (dec_true Shared00.fact69) (dec_false Shared00.fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FirstCountableCorsonNonEberlein.Space), inferInstance, ⟨Shared00.fact61, Shared00.fact62⟩, realises149⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨fact290, fact292, fact293, fact294, fact295, fact296, fact297, fact291, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact309, fact310, fact311, fact315, fact319, fact322, fact323, fact324, fact325, fact326, fact327, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false fact290) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_true fact291) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_false fact315) (dec_false fact319) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact313, fact314⟩, realises167⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨Shared01.fact125, Shared01.fact114, Shared01.fact104, Shared01.fact145, Shared01.fact112, Shared01.fact110, Shared01.fact115, Shared01.fact120, Shared01.fact128, Shared01.fact130, Shared01.fact117, Shared01.fact140, Shared01.fact144, Shared01.fact132, Shared01.fact109, Shared01.fact139, Shared01.fact134, Shared01.fact108, Shared01.fact116, Shared01.fact143, Shared01.fact146, Shared01.fact127, Shared01.fact126, Shared01.fact107, Shared01.fact121, Shared01.fact122, Shared01.fact113, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false Shared01.fact125) (dec_false Shared01.fact114) (dec_true Shared01.fact104) (dec_true Shared01.fact145) (dec_false Shared01.fact112) (dec_true Shared01.fact110) (dec_true Shared01.fact115) (dec_true Shared01.fact120) (dec_true Shared01.fact128) (dec_true Shared01.fact130) (dec_true Shared01.fact117) (dec_true Shared01.fact140) (dec_true Shared01.fact144) (dec_true Shared01.fact132) (dec_false Shared01.fact109) (dec_true Shared01.fact139) (dec_true Shared01.fact134) (dec_true Shared01.fact108) (dec_true Shared01.fact116) (dec_false Shared01.fact143) (dec_true Shared01.fact146) (dec_false Shared01.fact127) (dec_false Shared01.fact126) (dec_true Shared01.fact107) (dec_false Shared01.fact121) (dec_false Shared01.fact122) (dec_false Shared01.fact113) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨Shared01.fact106, Shared01.fact124⟩, realises170⟩
-- 1111111111111001111111111110: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (Finite Bool) ∧ (Countable Bool) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Bool) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.SeparableSpace Bool) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (SequentialSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) ∧ (TopologyByExample.RadialSpace Bool) ∧ (SeqCompactSpace Bool) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat Bool)) ∧ (PerfectlyNormalSpace Bool) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool) ∧ (CompletelyNormalSpace Bool) ∧ (TopologyByExample.HereditarilySeparableSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (ExtremallyDisconnected Bool) ∧ (TopologyByExample.FSpace Bool) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Bool) ∧ (TopologyByExample.EberleinCompactSpace Bool) ∧ (TopologyByExample.CorsonCompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) := ⟨Shared01.fact147, Shared01.fact157, fact330, Shared01.fact171, Shared01.fact154, Shared01.fact166, fact331, Shared01.fact164, fact332, fact333, fact335, fact337, Shared01.fact167, Shared01.fact165, fact338, fact339, fact340, fact341, fact334, fact342, Shared01.fact150, Shared01.fact161, Shared01.fact162, fact336, Shared01.fact159, Shared01.fact155, Shared01.fact156, Shared01.fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (Bool) = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  Core.mk_realises 134193151 (dec_true Shared01.fact147) (dec_true Shared01.fact157) (dec_true fact330) (dec_true Shared01.fact171) (dec_true Shared01.fact154) (dec_true Shared01.fact166) (dec_true fact331) (dec_true Shared01.fact164) (dec_true fact332) (dec_true fact333) (dec_true fact335) (dec_true fact337) (dec_true Shared01.fact167) (dec_false Shared01.fact165) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact334) (dec_true fact342) (dec_true Shared01.fact150) (dec_true Shared01.fact161) (dec_true Shared01.fact162) (dec_true fact336) (dec_true Shared01.fact159) (dec_true Shared01.fact155) (dec_true Shared01.fact156) (dec_false Shared01.fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared01.fact148, Shared01.fact168⟩, realises177⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
