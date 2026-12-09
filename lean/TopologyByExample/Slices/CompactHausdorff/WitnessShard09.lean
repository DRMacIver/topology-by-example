/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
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
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.Helly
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp1 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp2 := TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.Helly.Space)
private theorem fact0 : ¬(Finite (sp0)) :=
  propLogic96 _ _ _ Shared00.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic96 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact3 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic96 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp0)) :=
  propLogic96 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact153 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : SequentialSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact279 Shared03.fact157 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact280 Shared03.fact158 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact171 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SeqCompactSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact272 Shared03.fact164 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic117 _ _ _ Shared00.fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic101 _ _ _ Shared03.fact349 Shared03.fact152 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic96 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact166 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact143 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic96 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact271 Shared03.fact144 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ZeroDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact299 Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic96 _ _ _ Shared00.fact85 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact87 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared03.fact260 Shared03.fact142 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact159 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact154 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact27 : ¬(PreconnectedSpace (sp0)) :=
  have _h56 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h57 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact28 : CompactSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact260 Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : T2Space (sp0) :=
  propLogic98 _ _ _ Shared03.fact261 Shared03.fact145 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(Finite (sp3)) :=
  propLogic96 _ _ _ Shared00.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact32 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact33 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic96 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37 : ¬(FirstCountableTopology (sp3)) :=
  propLogic96 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact38 : FrechetUrysohnSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact278 Shared00.fact147 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact39 : SequentialSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact279 Shared00.fact148 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact280 Shared00.fact149 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact41 : TopologyByExample.RadialSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact285 Shared00.fact172 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42 : SeqCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact272 Shared00.fact174 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic117 _ _ _ Shared00.fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic101 _ _ _ Shared03.fact349 Shared00.fact138 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact167 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact135 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact173 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic96 _ _ _ Shared00.fact85 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact87 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared03.fact260 Shared00.fact134 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact153 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact142 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h118 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h119 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact58 : CompactSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact260 Shared00.fact134 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact59 : T2Space (sp3) :=
  propLogic98 _ _ _ Shared03.fact261 Shared00.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact60 : ¬(Finite (sp1)) :=
  propLogic96 _ _ _ Shared02.fact223 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact329 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact62 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact63 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared03.fact302 Shared03.fact141 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic98 _ _ _ Shared03.fact339 Shared03.fact173 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact318 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact66 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact319 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact67 : ¬(FirstCountableTopology (sp1)) :=
  propLogic96 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact68 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact153 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : SequentialSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact323 Shared03.fact157 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact324 Shared03.fact158 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact71 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact171 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : SeqCompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact312 Shared03.fact164 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic117 _ _ _ Shared00.fact120 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic101 _ _ _ Shared00.fact104 Shared03.fact152 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact308 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact166 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact143 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact330 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic98 _ _ _ Shared02.fact241 Shared03.fact144 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : ZeroDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact341 Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic96 _ _ _ Shared00.fact119 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact121 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared03.fact304 Shared03.fact142 Shared03.fact332 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact116 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact159 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact154 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : ¬(PreconnectedSpace (sp1)) :=
  have _h180 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h181 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : CompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact304 Shared03.fact142 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : T2Space (sp1) :=
  propLogic98 _ _ _ Shared03.fact310 Shared03.fact145 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(Finite (sp4)) :=
  propLogic96 _ _ _ Shared02.fact223 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact329 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact93 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared03.fact302 Shared00.fact133 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic98 _ _ _ Shared03.fact339 Shared00.fact175 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact318 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact319 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(FirstCountableTopology (sp4)) :=
  propLogic96 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : FrechetUrysohnSpace (sp4) :=
  propLogic98 _ _ _ Shared03.fact322 Shared00.fact147 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : SequentialSpace (sp4) :=
  propLogic98 _ _ _ Shared03.fact323 Shared00.fact148 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact100 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic98 _ _ _ Shared03.fact324 Shared00.fact149 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : TopologyByExample.RadialSpace (sp4) :=
  propLogic98 _ _ _ Shared00.fact126 Shared00.fact172 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact102 : SeqCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared03.fact312 Shared00.fact174 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic117 _ _ _ Shared00.fact120 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic101 _ _ _ Shared00.fact104 Shared00.fact138 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact308 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact106 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact167 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact135 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact330 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact173 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact176 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ Shared00.fact119 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact112 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ Shared00.fact121 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared03.fact304 Shared00.fact134 Shared03.fact332 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact114 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic96 _ _ _ Shared00.fact116 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact115 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact153 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact142 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact117 : ¬(PreconnectedSpace (sp4)) :=
  have _h242 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h243 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : CompactSpace (sp4) :=
  propLogic98 _ _ _ Shared03.fact304 Shared00.fact134 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact119 : T2Space (sp4) :=
  propLogic98 _ _ _ Shared03.fact310 Shared00.fact154 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact120 : ¬(SecondCountableTopology (sp2)) :=
  propLogic47 _ _ Shared03.fact172 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact122 : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic14 _ _ _ Shared03.fact142 Shared03.fact145 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : CompletelyRegularSpace (sp2) :=
  propLogic184 _ _ fact123 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h261 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic103 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact126 : ¬(Countable (sp2)) :=
  propLogic12 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (sp2)))
private theorem fact127 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic47 _ _ Shared03.fact149 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic54 _ _ Shared03.fact155 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact129 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic54 _ _ Shared03.fact156 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact130 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic47 _ _ Shared03.fact153 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact131 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h273 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact132 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic58 _ _ Shared03.fact152 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact133 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic58 _ _ Shared03.fact170 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact134 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic47 _ _ Shared03.fact143 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact135 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ Shared02.fact327 fact134 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact136 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic58 _ _ Shared03.fact167 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h286 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic103 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact138 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h290 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic103 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact139 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact140 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic47 _ _ Shared03.fact160 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact141 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic47 _ _ Shared03.fact148 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact142 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic58 _ _ Shared03.fact159 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact143 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic58 _ _ Shared03.fact154 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact144 : ¬(SecondCountableTopology (sp5)) :=
  have _h303 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared03.fact172 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact145 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact146 : ¬(Countable (sp5)) :=
  have _h307 : Nonempty (ℕ → Bool) := inferInstance
  have _h308 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact147 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic55 _ _ _ Shared03.fact42 Shared03.fact141 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact148 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic55 _ _ _ Shared03.fact97 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact149 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h315 : Nonempty (ℕ → Bool) := inferInstance
  have _h316 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared03.fact149 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact150 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact63 Shared03.fact155 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact151 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact152 : ¬(FirstCountableTopology (sp5)) :=
  have _h323 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared03.fact163 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact153 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h327 : Nonempty (ℕ → Bool) := inferInstance
  have _h328 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic90 _ _ _ Shared03.fact171 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact154 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact155 : SequentialSpace (sp5) :=
  propLogic93 _ _ _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact83 Shared03.fact157 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact156 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic89 _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact67 Shared03.fact158 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact157 : SeqCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact76 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact158 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h338 : Nonempty (ℕ → Bool) := inferInstance
  have _h339 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact159 : T2Space (sp5) :=
  propLogic55 _ _ _ Shared03.fact73 Shared03.fact145 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact160 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic28 _ _ _ fact159 fact157 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact161 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h346 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared03.fact170 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact162 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h349 : Nonempty (ℕ → Bool) := inferInstance
  have _h350 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic90 _ _ _ Shared03.fact166 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact163 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h353 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared03.fact143 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact164 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h356 : Nonempty (ℕ → Bool) := inferInstance
  have _h357 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic90 _ _ _ Shared03.fact167 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact165 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h360 : Nonempty (ℕ → Bool) := inferInstance
  have _h361 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact166 : ZeroDimensionalSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact98 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact167 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h366 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact168 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h369 : Nonempty (ℕ → Bool) := inferInstance
  have _h370 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic159 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact169 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h373 : Nonempty (ℕ → Bool) := inferInstance
  have _h374 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic91 _ _ _ _ _ Shared03.fact142 Shared03.fact168 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact170 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h377 : Nonempty (ℕ → Bool) := inferInstance
  have _h378 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared03.fact148 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact171 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h381 : Nonempty (ℕ → Bool) := inferInstance
  have _h382 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared03.fact159 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact172 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h385 : Nonempty (ℕ → Bool) := inferInstance
  have _h386 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared03.fact154 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact173 : ¬(PreconnectedSpace (sp5)) :=
  have _h389 : Nonempty (ℕ → Bool) := inferInstance
  have _h390 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact174 : CompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact45 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact175 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ Shared03.fact167 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact176 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
private theorem fact177 : ¬(SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact178 : ¬(Finite TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact179 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
private theorem fact180 : ¬(Countable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact181 : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum := TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
private theorem fact182 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
private theorem fact183 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact184 : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.separableSpace
private theorem fact185 : ∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact186 : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
private theorem fact187 : SequentialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact188 : TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact189 : TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact190 : CompactSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.compactSpace
private theorem fact191 : CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact192 : SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic37 _ _ _ fact187 fact191 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact193 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic25 _ _ _ fact192 fact178 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact194 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic20 _ _ fact181 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact195 : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
private theorem fact196 : ¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact197 : T2Space TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.t2Space
private theorem fact198 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic1 _ _ _ fact197 fact195 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact199 : T1Space TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact200 : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.preconnectedSpace
private theorem fact201 : ¬(DiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact202 : ¬(TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic10 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic33 _ _ _ fact199 fact202 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact204 : ¬(IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact196 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact205 : ¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic10 _ _ _ fact200 fact204 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact206 : WeaklyLocallyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact207 : RegularSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic18 _ _ _ fact197 fact206 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact208 : ¬(PreirreducibleSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic19 _ _ _ fact207 fact204 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact209 : ¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 _ _ _ fact200 fact208 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact210 : ¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic34 _ _ _ _ _ fact190 fact197 fact178 fact194 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := by
  have h447 : (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.HellyModDoubleArrow.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
  have h446 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) fact195 h447
  exact h446
private theorem fact212 : ¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic19 _ _ _ fact189 fact183 (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact213 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 _ _ _ fact185 fact183 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact214 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic19 _ _ _ fact184 fact183 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact215 : ¬(SecondCountableTopology (sp6)) :=
  have _h456 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact160 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact216 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact217 : ¬(Countable (sp6)) :=
  have _h460 : Nonempty (ℕ → Bool) := inferInstance
  have _h461 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact218 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic55 _ _ _ Shared03.fact42 Shared00.fact133 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) (h1 := h1) (h2 := h2))
private theorem fact219 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic55 _ _ _ Shared03.fact97 Shared00.fact175 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact220 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h468 : Nonempty (ℕ → Bool) := inferInstance
  have _h469 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact141 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact63 Shared00.fact139 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact222 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact223 : FirstCountableTopology (sp6) :=
  propLogic55 _ _ _ Shared03.fact83 Shared00.fact146 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact224 : FrechetUrysohnSpace (sp6) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)))
private theorem fact225 : SequentialSpace (sp6) :=
  propLogic93 _ _ _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact83 Shared00.fact148 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact226 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic89 _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact67 Shared00.fact149 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact227 : TopologyByExample.RadialSpace (sp6) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact228 : SeqCompactSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact76 Shared00.fact174 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact229 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h488 : Nonempty (ℕ → Bool) := inferInstance
  have _h489 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact230 : T2Space (sp6) :=
  propLogic55 _ _ _ Shared03.fact73 Shared00.fact154 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact231 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic28 _ _ _ fact230 fact228 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact232 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h496 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact140 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h499 : Nonempty (ℕ → Bool) := inferInstance
  have _h500 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic90 _ _ _ Shared00.fact167 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact234 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h503 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact135 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact235 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h506 : Nonempty (ℕ → Bool) := inferInstance
  have _h507 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic90 _ _ _ Shared00.fact143 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h510 : Nonempty (ℕ → Bool) := inferInstance
  have _h511 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h514 : Nonempty (ℕ → Bool) := inferInstance
  have _h515 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact176 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact238 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h518 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact239 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h521 : Nonempty (ℕ → Bool) := inferInstance
  have _h522 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic159 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact240 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h525 : Nonempty (ℕ → Bool) := inferInstance
  have _h526 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ _ _ Shared00.fact134 Shared00.fact168 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact241 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h529 : Nonempty (ℕ → Bool) := inferInstance
  have _h530 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact152 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact242 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h533 : Nonempty (ℕ → Bool) := inferInstance
  have _h534 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact153 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact243 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h537 : Nonempty (ℕ → Bool) := inferInstance
  have _h538 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact142 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact244 : ¬(PreconnectedSpace (sp6)) :=
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  have _h542 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact245 : CompactSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact45 Shared00.fact134 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
-- 0000000001101100000110000000: sum(fort-two-to-c, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  Core.mk_realises 1586688 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_true fact10) (dec_false fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact28, fact29⟩, realises29⟩
-- 0000000011111100000000000000: sum(fort-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact30, fact32, fact33, fact34, fact35, fact31, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16128 : Nat).testBit i.val) :=
  Core.mk_realises 16128 (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact31) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact58, fact59⟩, realises30⟩
-- 0001000000011100010010010000: lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨Shared00.fact200, Shared00.fact189, Shared00.fact177, Shared00.fact185, Shared00.fact207, Shared00.fact205, Shared00.fact191, Shared00.fact190, Shared00.fact202, Shared00.fact201, Shared00.fact192, Shared00.fact204, Shared00.fact209, Shared00.fact196, Shared00.fact184, Shared00.fact208, Shared00.fact203, Shared00.fact180, Shared00.fact206, Shared00.fact188, Shared00.fact181, Shared00.fact198, Shared00.fact199, Shared00.fact179, Shared00.fact194, Shared00.fact195, Shared00.fact186, Shared00.fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false Shared00.fact200) (dec_false Shared00.fact189) (dec_false Shared00.fact177) (dec_true Shared00.fact185) (dec_false Shared00.fact207) (dec_false Shared00.fact205) (dec_false Shared00.fact191) (dec_false Shared00.fact190) (dec_false Shared00.fact202) (dec_false Shared00.fact201) (dec_false Shared00.fact192) (dec_true Shared00.fact204) (dec_true Shared00.fact209) (dec_true Shared00.fact196) (dec_false Shared00.fact184) (dec_false Shared00.fact208) (dec_false Shared00.fact203) (dec_true Shared00.fact180) (dec_false Shared00.fact206) (dec_false Shared00.fact188) (dec_true Shared00.fact181) (dec_false Shared00.fact198) (dec_false Shared00.fact199) (dec_true Shared00.fact179) (dec_false Shared00.fact194) (dec_false Shared00.fact195) (dec_false Shared00.fact186) (dec_false Shared00.fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨Shared00.fact178, Shared00.fact187⟩, realises78⟩
-- 0011000001101100000110000000: sum(fort-uncountable, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact60, fact62, fact63, fact64, fact65, fact61, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  Core.mk_realises 1586700 (dec_false fact60) (dec_false fact62) (dec_true fact63) (dec_true fact64) (dec_false fact65) (dec_false fact61) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact88, fact89⟩, realises111⟩
-- 0011000011111100000000000000: sum(fort-uncountable, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact90, fact92, fact93, fact94, fact95, fact91, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16140 : Nat).testBit i.val) :=
  Core.mk_realises 16140 (dec_false fact90) (dec_false fact92) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact91) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16140 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact118, fact119⟩, realises112⟩
-- 0011011001101100000000000001: uniform-cone(franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) := ⟨fact121, fact126, Shared02.fact309, Shared02.fact329, fact127, fact128, fact129, Shared02.fact320, fact130, Shared02.fact323, Shared02.fact317, Shared02.fact322, Shared02.fact326, fact131, fact132, fact133, fact135, fact134, fact136, fact137, fact125, fact139, fact138, fact140, fact141, fact142, fact143, Shared02.fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  Core.mk_realises 134231660 (dec_false fact121) (dec_false fact126) (dec_true Shared02.fact309) (dec_true Shared02.fact329) (dec_false fact127) (dec_true fact128) (dec_true fact129) (dec_false Shared02.fact320) (dec_false fact130) (dec_true Shared02.fact323) (dec_true Shared02.fact317) (dec_false Shared02.fact322) (dec_true Shared02.fact326) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact135) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact125) (dec_false fact139) (dec_false fact138) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true Shared02.fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨Shared02.fact311, Shared02.fact327⟩, realises157⟩
-- 0011011001101100000010000000: product(cantor-set, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact153, fact157, fact158, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  Core.mk_realises 1062508 (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_false fact153) (dec_true fact157) (dec_true fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact174, fact159⟩, realises158⟩
-- 0011011001101100000110000000: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(Finite TopologyByExample.FranklinCompact.Space)) ∧ (¬(Countable TopologyByExample.FranklinCompact.Space)) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space)) := ⟨Shared03.fact160, fact175, Shared03.fact141, Shared03.fact173, Shared03.fact149, Shared03.fact155, Shared03.fact156, Shared03.fact163, Shared03.fact153, Shared03.fact157, Shared03.fact158, Shared03.fact171, Shared03.fact164, Shared03.fact165, Shared03.fact152, Shared03.fact170, Shared03.fact166, Shared03.fact143, Shared03.fact167, Shared03.fact144, Shared03.fact174, Shared03.fact162, Shared03.fact161, Shared03.fact168, Shared03.fact148, Shared03.fact159, Shared03.fact154, Shared03.fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  Core.mk_realises 1586796 (dec_false Shared03.fact160) (dec_false fact175) (dec_true Shared03.fact141) (dec_true Shared03.fact173) (dec_false Shared03.fact149) (dec_true Shared03.fact155) (dec_true Shared03.fact156) (dec_false Shared03.fact163) (dec_false Shared03.fact153) (dec_true Shared03.fact157) (dec_true Shared03.fact158) (dec_false Shared03.fact171) (dec_true Shared03.fact164) (dec_true Shared03.fact165) (dec_false Shared03.fact152) (dec_false Shared03.fact170) (dec_false Shared03.fact166) (dec_false Shared03.fact143) (dec_false Shared03.fact167) (dec_true Shared03.fact144) (dec_true Shared03.fact174) (dec_false Shared03.fact162) (dec_false Shared03.fact161) (dec_false Shared03.fact168) (dec_false Shared03.fact148) (dec_false Shared03.fact159) (dec_false Shared03.fact154) (dec_false Shared03.fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, ⟨Shared03.fact142, Shared03.fact145⟩, realises159⟩
-- 0011011011111100000000000001: helly-mod-double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(Countable TopologyByExample.HellyModDoubleArrow.Space)) ∧ (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) := ⟨fact178, fact180, fact181, fact182, fact183, fact184, fact185, fact176, fact186, fact187, fact188, fact189, fact192, fact193, fact194, fact196, fact198, fact195, fact179, fact203, fact205, fact209, fact210, fact211, fact212, fact213, fact214, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.HellyModDoubleArrow.Space) = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  Core.mk_realises 134233964 (dec_false fact178) (dec_false fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_false fact176) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact195) (dec_false fact179) (dec_false fact203) (dec_false fact205) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HellyModDoubleArrow.Space), inferInstance, ⟨fact190, fact197⟩, realises161⟩
-- 0011011111111100000000000000: product(cantor-set, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.Helly.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) := ⟨fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.Helly.Space)) = (fun i ↦ (16364 : Nat).testBit i.val) :=
  Core.mk_realises 16364 (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16364 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact245, fact230⟩, realises164⟩
-- 0011011111111100000000000001: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space) := ⟨Shared00.fact161, Shared00.fact144, Shared00.fact133, Shared00.fact175, Shared00.fact141, Shared00.fact139, Shared00.fact145, Shared00.fact146, Shared00.fact147, Shared00.fact148, Shared00.fact149, Shared00.fact172, Shared00.fact174, Shared00.fact166, Shared00.fact138, Shared00.fact140, Shared00.fact167, Shared00.fact135, Shared00.fact143, Shared00.fact173, Shared00.fact176, Shared00.fact159, Shared00.fact162, Shared00.fact168, Shared00.fact152, Shared00.fact153, Shared00.fact142, Shared00.fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  Core.mk_realises 134234092 (dec_false Shared00.fact161) (dec_false Shared00.fact144) (dec_true Shared00.fact133) (dec_true Shared00.fact175) (dec_false Shared00.fact141) (dec_true Shared00.fact139) (dec_true Shared00.fact145) (dec_true Shared00.fact146) (dec_true Shared00.fact147) (dec_true Shared00.fact148) (dec_true Shared00.fact149) (dec_true Shared00.fact172) (dec_true Shared00.fact174) (dec_true Shared00.fact166) (dec_false Shared00.fact138) (dec_false Shared00.fact140) (dec_false Shared00.fact167) (dec_false Shared00.fact135) (dec_false Shared00.fact143) (dec_false Shared00.fact173) (dec_false Shared00.fact176) (dec_false Shared00.fact159) (dec_false Shared00.fact162) (dec_false Shared00.fact168) (dec_false Shared00.fact152) (dec_false Shared00.fact153) (dec_false Shared00.fact142) (dec_true Shared00.fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, ⟨Shared00.fact134, Shared00.fact154⟩, realises165⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
