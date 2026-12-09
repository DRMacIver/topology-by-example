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
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
  propLogic64 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact3 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic64 _ _ _ Shared00.fact93 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic64 _ _ _ Shared00.fact92 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact122 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared00.fact109 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp0)) :=
  propLogic64 _ _ _ Shared00.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact184 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : SequentialSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact110 Shared01.fact188 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact111 Shared01.fact189 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact202 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SeqCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact108 Shared01.fact195 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic94 _ _ _ Shared00.fact117 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic69 _ _ _ Shared00.fact103 Shared01.fact183 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact123 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact197 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact174 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact120 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact97 Shared01.fact175 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ZeroDimensionalSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact98 Shared01.fact205 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic64 _ _ _ Shared00.fact116 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared00.fact90 Shared01.fact173 Shared00.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact190 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic62 _ _ _ Shared01.fact185 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact27 : ¬(PreconnectedSpace (sp0)) :=
  have _h56 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h57 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact28 : CompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact90 Shared01.fact173 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : T2Space (sp0) :=
  propLogic66 _ _ _ Shared00.fact91 Shared01.fact176 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(Finite (sp3)) :=
  propLogic64 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact32 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact33 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic64 _ _ _ Shared00.fact93 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic64 _ _ _ Shared00.fact92 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact122 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared00.fact109 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37 : ¬(FirstCountableTopology (sp3)) :=
  propLogic64 _ _ _ Shared00.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact38 : FrechetUrysohnSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact104 Shared00.fact142 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact39 : SequentialSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact110 Shared00.fact143 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact111 Shared00.fact144 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact41 : TopologyByExample.RadialSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact105 Shared00.fact167 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42 : SeqCompactSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact108 Shared00.fact169 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic94 _ _ _ Shared00.fact117 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic69 _ _ _ Shared00.fact103 Shared00.fact133 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact123 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact162 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact130 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact120 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact168 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact171 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic64 _ _ _ Shared00.fact116 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared00.fact90 Shared00.fact129 Shared00.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic64 _ _ _ Shared00.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact148 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared00.fact137 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h118 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h119 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact58 : CompactSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact90 Shared00.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact59 : T2Space (sp3) :=
  propLogic66 _ _ _ Shared00.fact91 Shared00.fact149 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact60 : ¬(Finite (sp1)) :=
  propLogic64 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact110 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact62 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact63 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic66 _ _ _ Shared02.fact85 Shared01.fact172 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic66 _ _ _ Shared02.fact118 Shared01.fact204 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact66 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared02.fact97 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact67 : ¬(FirstCountableTopology (sp1)) :=
  propLogic64 _ _ _ Shared02.fact95 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact68 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact184 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : SequentialSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact100 Shared01.fact188 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact101 Shared01.fact189 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact71 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact202 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : SeqCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact91 Shared01.fact195 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic94 _ _ _ Shared02.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic69 _ _ _ Shared02.fact92 Shared01.fact183 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact113 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact197 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact174 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact115 Shared01.fact175 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : ZeroDimensionalSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact88 Shared01.fact205 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic64 _ _ _ Shared02.fact107 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact109 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared02.fact86 Shared01.fact173 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic64 _ _ _ Shared02.fact104 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact190 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact185 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : ¬(PreconnectedSpace (sp1)) :=
  have _h180 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h181 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact86 Shared01.fact173 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : T2Space (sp1) :=
  propLogic66 _ _ _ Shared02.fact90 Shared01.fact176 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(Finite (sp4)) :=
  propLogic64 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact110 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact93 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic66 _ _ _ Shared02.fact85 Shared00.fact128 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic66 _ _ _ Shared02.fact118 Shared00.fact170 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared02.fact97 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(FirstCountableTopology (sp4)) :=
  propLogic64 _ _ _ Shared02.fact95 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : FrechetUrysohnSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact99 Shared00.fact142 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : SequentialSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact100 Shared00.fact143 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact100 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact101 Shared00.fact144 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : TopologyByExample.RadialSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact114 Shared00.fact167 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact102 : SeqCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact91 Shared00.fact169 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic94 _ _ _ Shared02.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic69 _ _ _ Shared02.fact92 Shared00.fact133 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact113 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact106 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact162 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact130 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact168 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact171 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic64 _ _ _ Shared02.fact107 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact112 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact109 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared02.fact86 Shared00.fact129 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact114 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact104 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact115 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact148 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared00.fact137 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact117 : ¬(PreconnectedSpace (sp4)) :=
  have _h242 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h243 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : CompactSpace (sp4) :=
  propLogic66 _ _ _ Shared02.fact86 Shared00.fact129 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact119 : T2Space (sp4) :=
  propLogic66 _ _ _ Shared02.fact90 Shared00.fact149 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact120 : ¬(SecondCountableTopology (sp2)) :=
  propLogic108 _ _ Shared01.fact203 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact122 : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic39 _ _ _ Shared01.fact173 Shared01.fact176 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : CompletelyRegularSpace (sp2) :=
  propLogic183 _ _ fact123 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h261 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact126 : ¬(Countable (sp2)) :=
  propLogic12 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (sp2)))
private theorem fact127 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic105 _ _ Shared01.fact172 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact128 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic105 _ _ Shared01.fact204 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact180 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact130 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic105 _ _ Shared01.fact186 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact131 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic105 _ _ Shared01.fact187 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact132 : ¬(FirstCountableTopology (sp2)) :=
  propLogic107 _ _ Shared01.fact194 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact133 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact184 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact134 : SequentialSpace (sp2) :=
  propLogic105 _ _ Shared01.fact188 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact135 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic155 _ _ _ _ Shared01.fact173 Shared01.fact176 Shared01.fact189 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact136 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact202 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact137 : SeqCompactSpace (sp2) :=
  propLogic105 _ _ Shared01.fact195 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact138 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h287 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic84 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact139 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic107 _ _ Shared01.fact183 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact140 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic107 _ _ Shared01.fact201 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact141 : T2Space (sp2) :=
  propLogic3 _ _ Shared01.fact176 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact142 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact174 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact143 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ fact141 fact142 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact144 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic107 _ _ Shared01.fact198 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h302 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact146 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h306 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact147 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact148 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic108 _ _ Shared01.fact191 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact149 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact179 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact150 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic107 _ _ Shared01.fact190 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact151 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic107 _ _ Shared01.fact185 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact152 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact153 : PreconnectedSpace (sp2) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact154 : CompactSpace (sp2) :=
  have _h322 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ Shared01.fact173 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact155 : ¬(SecondCountableTopology (sp5)) :=
  have _h326 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact203 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact156 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact157 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact158 : ¬(Countable (sp5)) :=
  have _h330 : Nonempty (ℕ → Bool) := inferInstance
  have _h331 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic82 _ _ _ fact157 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact159 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact160 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic6 _ _ fact159 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact161 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic145 _ _ _ fact160 Shared01.fact172 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact162 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic3 _ _ Shared01.fact171 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact163 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic145 _ _ _ fact162 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact164 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h342 : Nonempty (ℕ → Bool) := inferInstance
  have _h343 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared01.fact180 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact165 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact166 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact166 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic145 _ _ _ fact165 Shared01.fact186 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact167 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact168 : ¬(FirstCountableTopology (sp5)) :=
  have _h352 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact194 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact169 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h356 : Nonempty (ℕ → Bool) := inferInstance
  have _h357 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic147 _ _ _ Shared01.fact202 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact170 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact171 : CompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact148 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact172 : T2Space (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact168 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact173 : FirstCountableTopology (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact164 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact174 : SequentialSpace (sp5) :=
  propLogic161 _ _ _ _ _ _ _ _ _ fact171 fact172 fact173 Shared01.fact188 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact175 : SecondCountableTopology (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact163 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact176 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact177 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact178 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic163 _ _ _ _ _ _ _ fact171 fact172 fact177 Shared01.fact189 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact179 : SeqCompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact180 : SeqCompactSpace (sp5) :=
  propLogic145 _ _ _ fact179 Shared01.fact195 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact181 : ¬(Finite (ℕ → Bool)) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact182 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic28 _ _ _ fact179 fact181 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact183 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h385 : Nonempty (ℕ → Bool) := inferInstance
  have _h386 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic89 _ _ _ fact182 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact184 : T2Space (sp5) :=
  propLogic145 _ _ _ fact172 Shared01.fact176 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact185 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic37 _ _ _ fact184 fact180 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact186 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h393 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact201 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact187 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h396 : Nonempty (ℕ → Bool) := inferInstance
  have _h397 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic147 _ _ _ Shared01.fact197 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact188 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h400 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact174 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact189 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h403 : Nonempty (ℕ → Bool) := inferInstance
  have _h404 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic147 _ _ _ Shared01.fact198 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic115 _ _ Shared01.fact152 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact191 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h409 : Nonempty (ℕ → Bool) := inferInstance
  have _h410 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic82 _ _ _ fact190 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact192 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact150 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact193 : ZeroDimensionalSpace (sp5) :=
  propLogic145 _ _ _ fact192 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact194 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic27 _ _ _ fact179 fact181 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact195 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic23 _ _ _ fact172 fact194 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact196 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h421 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ fact195 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact197 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact151 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact198 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic29 _ _ _ _ fact197 fact172 fact182 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact199 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h428 : Nonempty (ℕ → Bool) := inferInstance
  have _h429 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic148 _ _ _ fact198 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact200 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h432 : Nonempty (ℕ → Bool) := inferInstance
  have _h433 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic154 _ _ _ _ _ Shared01.fact173 Shared01.fact199 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact201 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h436 : Nonempty (ℕ → Bool) := inferInstance
  have _h437 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared01.fact179 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact202 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h440 : Nonempty (ℕ → Bool) := inferInstance
  have _h441 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared01.fact190 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact203 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h444 : Nonempty (ℕ → Bool) := inferInstance
  have _h445 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic87 _ _ _ Shared01.fact185 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact204 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic107 _ _ Shared01.fact153 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact205 : ¬(PreconnectedSpace (sp5)) :=
  have _h450 : Nonempty (ℕ → Bool) := inferInstance
  have _h451 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic82 _ _ _ fact204 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact206 : CompactSpace (sp5) :=
  propLogic145 _ _ _ fact171 Shared01.fact173 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact207 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact208 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
private theorem fact209 : ¬(SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact210 : ¬(Finite TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact211 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
private theorem fact212 : ¬(Countable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact213 : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum := TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
private theorem fact214 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
private theorem fact215 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact216 : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.separableSpace
private theorem fact217 : ∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact218 : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
private theorem fact219 : SequentialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact220 : TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact221 : TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact222 : CompactSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.compactSpace
private theorem fact223 : CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact224 : SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic19 _ _ _ fact219 fact223 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact225 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic28 _ _ _ fact224 fact210 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact226 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic17 _ _ fact213 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact227 : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
private theorem fact228 : ¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact229 : T2Space TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.t2Space
private theorem fact230 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic1 _ _ _ fact229 fact227 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact231 : T1Space TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact232 : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.preconnectedSpace
private theorem fact233 : ¬(DiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact234 : ¬(TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic10 _ _ _ fact232 fact233 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic32 _ _ _ fact231 fact234 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact236 : ¬(IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact237 : ¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic10 _ _ _ fact232 fact236 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact238 : WeaklyLocallyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact239 : RegularSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic16 _ _ _ fact229 fact238 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact240 : ¬(PreirreducibleSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic23 _ _ _ fact239 fact236 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact241 : ¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 _ _ _ fact232 fact240 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact242 : ¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic33 _ _ _ _ _ fact222 fact229 fact210 fact226 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := by
  have h508 : (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.HellyModDoubleArrow.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
  have h507 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) fact227 h508
  exact h507
private theorem fact244 : ¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic23 _ _ _ fact221 fact215 (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact245 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 _ _ _ fact217 fact215 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact246 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic23 _ _ _ fact216 fact215 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact247 : ¬(SecondCountableTopology (sp6)) :=
  have _h517 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact155 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact248 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact247 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact249 : ¬(Countable (sp6)) :=
  have _h521 : Nonempty (ℕ → Bool) := inferInstance
  have _h522 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic82 _ _ _ fact157 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact250 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic145 _ _ _ fact160 Shared00.fact128 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) (h1 := h1) (h2 := h2))
private theorem fact251 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic145 _ _ _ fact162 Shared00.fact170 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h529 : Nonempty (ℕ → Bool) := inferInstance
  have _h530 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact136 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact253 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic145 _ _ _ fact165 Shared00.fact134 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact254 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact255 : FirstCountableTopology (sp6) :=
  propLogic145 _ _ _ fact173 Shared00.fact141 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact256 : FrechetUrysohnSpace (sp6) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)))
private theorem fact257 : SequentialSpace (sp6) :=
  propLogic161 _ _ _ _ _ _ _ _ _ fact171 fact172 fact173 Shared00.fact143 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact258 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic163 _ _ _ _ _ _ _ fact171 fact172 fact177 Shared00.fact144 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact259 : TopologyByExample.RadialSpace (sp6) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact260 : SeqCompactSpace (sp6) :=
  propLogic145 _ _ _ fact179 Shared00.fact169 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact261 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h549 : Nonempty (ℕ → Bool) := inferInstance
  have _h550 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic89 _ _ _ fact182 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact262 : T2Space (sp6) :=
  propLogic145 _ _ _ fact172 Shared00.fact149 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact263 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic37 _ _ _ fact262 fact260 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact264 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h557 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact135 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact265 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h560 : Nonempty (ℕ → Bool) := inferInstance
  have _h561 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic147 _ _ _ Shared00.fact162 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact266 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h564 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact130 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact267 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h567 : Nonempty (ℕ → Bool) := inferInstance
  have _h568 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic147 _ _ _ Shared00.fact138 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact268 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h571 : Nonempty (ℕ → Bool) := inferInstance
  have _h572 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic82 _ _ _ fact190 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h575 : Nonempty (ℕ → Bool) := inferInstance
  have _h576 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact171 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact270 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h579 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic70 _ _ fact195 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact271 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h582 : Nonempty (ℕ → Bool) := inferInstance
  have _h583 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic148 _ _ _ fact198 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact272 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h586 : Nonempty (ℕ → Bool) := inferInstance
  have _h587 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic154 _ _ _ _ _ Shared00.fact129 Shared00.fact163 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact273 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h590 : Nonempty (ℕ → Bool) := inferInstance
  have _h591 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact147 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact274 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h594 : Nonempty (ℕ → Bool) := inferInstance
  have _h595 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact148 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact275 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h598 : Nonempty (ℕ → Bool) := inferInstance
  have _h599 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic87 _ _ _ Shared00.fact137 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact276 : ¬(PreconnectedSpace (sp6)) :=
  have _h602 : Nonempty (ℕ → Bool) := inferInstance
  have _h603 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic82 _ _ _ fact204 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact277 : CompactSpace (sp6) :=
  propLogic145 _ _ _ fact171 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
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
theorem witness78 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨Shared03.fact120, Shared03.fact109, Shared03.fact97, Shared03.fact105, Shared03.fact127, Shared03.fact125, Shared03.fact111, Shared03.fact110, Shared03.fact122, Shared03.fact121, Shared03.fact112, Shared03.fact124, Shared03.fact129, Shared03.fact116, Shared03.fact104, Shared03.fact128, Shared03.fact123, Shared03.fact100, Shared03.fact126, Shared03.fact108, Shared03.fact101, Shared03.fact118, Shared03.fact119, Shared03.fact99, Shared03.fact114, Shared03.fact115, Shared03.fact106, Shared03.fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false Shared03.fact120) (dec_false Shared03.fact109) (dec_false Shared03.fact97) (dec_true Shared03.fact105) (dec_false Shared03.fact127) (dec_false Shared03.fact125) (dec_false Shared03.fact111) (dec_false Shared03.fact110) (dec_false Shared03.fact122) (dec_false Shared03.fact121) (dec_false Shared03.fact112) (dec_true Shared03.fact124) (dec_true Shared03.fact129) (dec_true Shared03.fact116) (dec_false Shared03.fact104) (dec_false Shared03.fact128) (dec_false Shared03.fact123) (dec_true Shared03.fact100) (dec_false Shared03.fact126) (dec_false Shared03.fact108) (dec_true Shared03.fact101) (dec_false Shared03.fact118) (dec_false Shared03.fact119) (dec_true Shared03.fact99) (dec_false Shared03.fact114) (dec_false Shared03.fact115) (dec_false Shared03.fact106) (dec_false Shared03.fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨Shared03.fact98, Shared03.fact107⟩, realises78⟩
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
theorem witness157 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) := ⟨fact121, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact143, fact142, fact144, fact145, fact125, fact147, fact146, fact148, fact149, fact150, fact151, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  Core.mk_realises 134231660 (dec_false fact121) (dec_false fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact125) (dec_false fact147) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact154, fact141⟩, realises157⟩
-- 0011011001101100000010000000: product(cantor-set, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact156, fact158, fact161, fact163, fact164, fact166, fact167, fact168, fact170, fact174, fact178, fact169, fact180, fact183, fact185, fact186, fact187, fact188, fact189, fact191, fact193, fact196, fact199, fact200, fact201, fact202, fact203, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  Core.mk_realises 1062508 (dec_false fact156) (dec_false fact158) (dec_true fact161) (dec_true fact163) (dec_false fact164) (dec_true fact166) (dec_true fact167) (dec_false fact168) (dec_false fact170) (dec_true fact174) (dec_true fact178) (dec_false fact169) (dec_true fact180) (dec_true fact183) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_true fact193) (dec_false fact196) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact206, fact184⟩, realises158⟩
-- 0011011001101100000110000000: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(Finite TopologyByExample.FranklinCompact.Space)) ∧ (¬(Countable TopologyByExample.FranklinCompact.Space)) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space)) := ⟨Shared01.fact191, fact207, Shared01.fact172, Shared01.fact204, Shared01.fact180, Shared01.fact186, Shared01.fact187, Shared01.fact194, Shared01.fact184, Shared01.fact188, Shared01.fact189, Shared01.fact202, Shared01.fact195, Shared01.fact196, Shared01.fact183, Shared01.fact201, Shared01.fact197, Shared01.fact174, Shared01.fact198, Shared01.fact175, Shared01.fact205, Shared01.fact193, Shared01.fact192, Shared01.fact199, Shared01.fact179, Shared01.fact190, Shared01.fact185, Shared01.fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  Core.mk_realises 1586796 (dec_false Shared01.fact191) (dec_false fact207) (dec_true Shared01.fact172) (dec_true Shared01.fact204) (dec_false Shared01.fact180) (dec_true Shared01.fact186) (dec_true Shared01.fact187) (dec_false Shared01.fact194) (dec_false Shared01.fact184) (dec_true Shared01.fact188) (dec_true Shared01.fact189) (dec_false Shared01.fact202) (dec_true Shared01.fact195) (dec_true Shared01.fact196) (dec_false Shared01.fact183) (dec_false Shared01.fact201) (dec_false Shared01.fact197) (dec_false Shared01.fact174) (dec_false Shared01.fact198) (dec_true Shared01.fact175) (dec_true Shared01.fact205) (dec_false Shared01.fact193) (dec_false Shared01.fact192) (dec_false Shared01.fact199) (dec_false Shared01.fact179) (dec_false Shared01.fact190) (dec_false Shared01.fact185) (dec_false Shared01.fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, ⟨Shared01.fact173, Shared01.fact176⟩, realises159⟩
-- 0011011011111100000000000001: helly-mod-double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(Countable TopologyByExample.HellyModDoubleArrow.Space)) ∧ (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) := ⟨fact210, fact212, fact213, fact214, fact215, fact216, fact217, fact208, fact218, fact219, fact220, fact221, fact224, fact225, fact226, fact228, fact230, fact227, fact211, fact235, fact237, fact241, fact242, fact243, fact244, fact245, fact246, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.HellyModDoubleArrow.Space) = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  Core.mk_realises 134233964 (dec_false fact210) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_false fact208) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact227) (dec_false fact211) (dec_false fact235) (dec_false fact237) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HellyModDoubleArrow.Space), inferInstance, ⟨fact222, fact229⟩, realises161⟩
-- 0011011111111100000000000000: product(cantor-set, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.Helly.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) := ⟨fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.Helly.Space)) = (fun i ↦ (16364 : Nat).testBit i.val) :=
  Core.mk_realises 16364 (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16364 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact277, fact262⟩, realises164⟩
-- 0011011111111100000000000001: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space) := ⟨Shared00.fact156, Shared00.fact139, Shared00.fact128, Shared00.fact170, Shared00.fact136, Shared00.fact134, Shared00.fact140, Shared00.fact141, Shared00.fact142, Shared00.fact143, Shared00.fact144, Shared00.fact167, Shared00.fact169, Shared00.fact161, Shared00.fact133, Shared00.fact135, Shared00.fact162, Shared00.fact130, Shared00.fact138, Shared00.fact168, Shared00.fact171, Shared00.fact154, Shared00.fact157, Shared00.fact163, Shared00.fact147, Shared00.fact148, Shared00.fact137, Shared00.fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  Core.mk_realises 134234092 (dec_false Shared00.fact156) (dec_false Shared00.fact139) (dec_true Shared00.fact128) (dec_true Shared00.fact170) (dec_false Shared00.fact136) (dec_true Shared00.fact134) (dec_true Shared00.fact140) (dec_true Shared00.fact141) (dec_true Shared00.fact142) (dec_true Shared00.fact143) (dec_true Shared00.fact144) (dec_true Shared00.fact167) (dec_true Shared00.fact169) (dec_true Shared00.fact161) (dec_false Shared00.fact133) (dec_false Shared00.fact135) (dec_false Shared00.fact162) (dec_false Shared00.fact130) (dec_false Shared00.fact138) (dec_false Shared00.fact168) (dec_false Shared00.fact171) (dec_false Shared00.fact154) (dec_false Shared00.fact157) (dec_false Shared00.fact163) (dec_false Shared00.fact147) (dec_false Shared00.fact148) (dec_false Shared00.fact137) (dec_true Shared00.fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, ⟨Shared00.fact129, Shared00.fact149⟩, realises165⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
