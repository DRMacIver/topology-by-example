/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FiniteRealIntervalSums
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedExamples
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ConvexLocalArcs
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))
private noncomputable abbrev sp1 := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)
private noncomputable abbrev sp2 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) × (Circle × Circle)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp6 := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
private noncomputable abbrev sp7 := (Circle × Circle) ⊕ (Circle × Circle)
private noncomputable abbrev sp8 := unitInterval ⊕ unitInterval
private theorem fact0 : ¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact1 : ¬(Finite (sp1)) :=
  propLogic63 _ _ _ fact0 («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2 : ¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable (sp1)) :=
  propLogic63 _ _ _ fact2 («conditional_rule.sum-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact4 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic144 _ _ Shared01.fact5 Shared01.fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
private theorem fact5 : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ Shared02.fact69 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact6 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ fact5 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact7 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact41 Shared01.fact41 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact8 : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact109 fact7 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic65 _ _ _ fact8 fact7 («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact77 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic63 _ _ _ fact10 («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact12 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact37 Shared01.fact37 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact13 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact75 fact12 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact14 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic65 _ _ _ fact13 fact12 («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact15 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
private theorem fact16 : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic90 _ _ _ Shared02.fact80 fact15 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact17 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact16 fact15 («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact18 : FirstCountableTopology (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact4 Shared01.fact4 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact19 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact85 fact18 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact20 : FirstCountableTopology (sp1) :=
  propLogic65 _ _ _ fact19 fact18 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact21 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact22 : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact93 fact21 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact23 : FrechetUrysohnSpace (sp1) :=
  propLogic65 _ _ _ fact22 fact21 («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact24 : SequentialSpace (Circle × Circle) :=
  propLogic159 _ _ _ _ _ Shared01.fact1 Shared01.fact3 Shared01.fact4 Shared01.fact38 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact25 : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact95 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact26 : SequentialSpace (sp1) :=
  propLogic65 _ _ _ fact25 fact24 («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact27 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic160 _ _ _ _ Shared01.fact1 Shared01.fact3 Shared01.fact25 Shared01.fact25 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact82 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic65 _ _ _ fact28 fact27 («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact30 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic7 _ _ fact21 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem fact31 : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact105 fact30 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact32 : TopologyByExample.RadialSpace (sp1) :=
  propLogic65 _ _ _ fact31 fact30 («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact33 : SeqCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact39 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact107 fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact35 : SeqCompactSpace (sp1) :=
  propLogic65 _ _ _ fact34 fact33 («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact36 : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic96 _ _ _ Shared02.fact97 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact37 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic72 _ _ _ fact36 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact38 : T2Space (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact3 Shared01.fact3 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic41 _ _ _ fact38 fact33 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)))
private theorem fact40 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic97 _ _ _ Shared02.fact74 fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact41 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic68 _ _ _ fact40 fact39 («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact42 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic184 _ _ _ _ _ Shared01.fact1 Shared01.fact3 Shared01.fact6 Shared01.fact1 Shared01.fact3 Shared01.fact6 Shared01.fact23 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact43 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact104 fact42 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact44 : PerfectlyNormalSpace (sp1) :=
  propLogic65 _ _ _ fact43 fact42 («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact45 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact2 Shared01.fact2 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem fact47 : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact99 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact48 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic65 _ _ _ fact47 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact49 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact50 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact73 fact49 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact51 : CompletelyNormalSpace (sp1) :=
  propLogic65 _ _ _ fact50 fact49 («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact52 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic185 _ _ _ Shared01.fact24 Shared01.fact23 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact53 : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact81 fact52 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact54 : TopologyByExample.HereditarilySeparableSpace (sp1) :=
  propLogic65 _ _ _ fact53 fact52 («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact55 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact56 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ fact55 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact57 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h118 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h119 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic145 _ _ Shared01.fact42 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact58 : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic94 _ _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact60 : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact92 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact61 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact91 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic63 _ _ _ fact62 («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact64 : CompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact1 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact65 : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact71 fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h139 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic186 _ _ _ Shared01.fact1 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact67 : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact71 fact64 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ fact65 fact64 fact67 («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact86 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic63 _ _ _ fact69 («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact71 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact87 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact72 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact71 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact73 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared02.fact78 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact73 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact75 : ¬(PreconnectedSpace (sp1)) :=
  have h158 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h158
  have h159 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h159
  have h157 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h157
  have _h156 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := inferInstance
  have h161 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h161
  have h162 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h162
  have _h160 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact76 : CompactSpace (sp1) :=
  propLogic65 _ _ _ fact65 fact64 («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact77 : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic90 _ _ _ Shared02.fact89 fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact78 : T2Space (sp1) :=
  propLogic65 _ _ _ fact77 fact38 («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact79 : ¬(Finite (sp3)) :=
  propLogic63 _ _ _ Shared03.fact133 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact80 : ¬(Countable (sp3)) :=
  propLogic63 _ _ _ Shared03.fact127 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact81 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact116 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic63 _ _ _ Shared03.fact115 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact120 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact84 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact143 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact85 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact128 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact86 : ¬(FirstCountableTopology (sp3)) :=
  propLogic63 _ _ _ Shared03.fact125 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact87 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact137 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact88 : ¬(SequentialSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact136 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact129 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact90 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h194 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h193 : TopologyByExample.RadialSpace unitInterval := propLogic7 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact90 h194
    exact h193
private theorem fact92 : TopologyByExample.RadialSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact142 fact91 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact93 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem fact94 : CountablyCompactSpace unitInterval :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h200 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h197 : SeqCompactSpace unitInterval := propLogic15 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact90 fact94 h200
    exact h197
private theorem fact96 : SeqCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact139 fact95 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic72 _ _ _ Shared03.fact140 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h207 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h206 : CompletelyNormalSpace unitInterval := propLogic1 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact90 h207
    exact h206
private theorem fact99 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic68 _ _ _ Shared03.fact118 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact101 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact126 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact102 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact119 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact103 : CompletelyNormalSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact117 fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact104 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact141 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact105 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
private theorem fact106 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact107 : ¬(DiscreteTopology unitInterval) :=
  propLogic22 _ _ _ fact93 fact106 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic19 _ _ _ fact105 fact107 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ fact108 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact110 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
private theorem fact111 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
private theorem fact112 : PreconnectedSpace unitInterval :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (unitInterval)))
private theorem fact113 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem fact114 : T2Space unitInterval :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem fact115 : ¬(Subsingleton unitInterval) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval)))
private theorem fact116 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic8 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)))
private theorem fact117 : ¬(IndiscreteTopology unitInterval) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)))
private theorem fact118 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic16 _ _ _ fact112 fact117 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact120 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic63 _ _ _ Shared03.fact135 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact121 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact134 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h245 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h244 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic125 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact112 fact93 Shared03.fact113 fact90 h245
    exact h244
private theorem fact123 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact130 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact124 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact131 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact125 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact121 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact126 : ¬(PreconnectedSpace (sp3)) :=
  have _h253 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h254 : Nonempty unitInterval := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact127 : CompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact112 fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact128 : T2Space (sp3) :=
  propLogic65 _ _ _ Shared03.fact114 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact129 : ¬(Finite (sp6)) :=
  propLogic63 _ _ _ Shared02.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact130 : ¬(Countable (sp6)) :=
  propLogic63 _ _ _ Shared02.fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact131 : FirstCountableTopology unitInterval :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact132 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic17 _ _ _ _ fact93 fact114 fact131 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)))
private theorem fact133 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ Shared02.fact69 fact132 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact134 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
private theorem fact135 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ _ fact94 fact134 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact137 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic65 _ _ _ Shared02.fact109 fact136 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact138 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact77 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact139 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
private theorem fact140 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact75 fact139 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact141 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic2 _ _ _ fact93 fact113 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact142 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (unitInterval)))
private theorem fact143 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ Shared02.fact80 fact142 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact144 : FirstCountableTopology (sp6) :=
  propLogic65 _ _ _ Shared02.fact85 fact131 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact145 : FrechetUrysohnSpace unitInterval :=
  propLogic7 _ _ fact131 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem fact146 : FrechetUrysohnSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact93 fact145 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact147 : SequentialSpace unitInterval :=
  propLogic7 _ _ fact145 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)))
private theorem fact148 : SequentialSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact95 fact147 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact149 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem fact150 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)))
private theorem fact151 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact82 fact150 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact152 : TopologyByExample.RadialSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact105 fact91 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact153 : SeqCompactSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact107 fact95 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact154 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic72 _ _ _ Shared02.fact97 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact155 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic68 _ _ _ Shared02.fact74 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact156 : PerfectlyNormalSpace unitInterval :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact157 : PerfectlyNormalSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact104 fact156 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact158 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact159 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact99 fact158 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact160 : CompletelyNormalSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact73 fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact161 : TopologyByExample.HereditarilySeparableSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact81 fact149 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact164 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic63 _ _ _ Shared02.fact92 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact165 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact91 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h335 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h334 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic125 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact71 fact93 Shared02.fact72 fact90 h335
    exact h334
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact86 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact87 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact78 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact170 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact102 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(PreconnectedSpace (sp6)) := by
  have h345 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (PreconnectedSpace (sp6)) → (LocallyConnectedSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : PreconnectedSpace (sp6) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp6))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp6))
  have h342 : ¬(PreconnectedSpace (sp6)) := propLogic42 (PreconnectedSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (LocallyConnectedSpace (sp6)) fact166 fact170 h345
  exact h342
private theorem fact172 : CompactSpace (sp6) :=
  propLogic65 _ _ _ Shared02.fact71 fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact173 : T2Space (sp6) :=
  propLogic65 _ _ _ Shared02.fact89 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact174 : ¬(Finite (sp2)) :=
  have _h351 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h353 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h353
  have h354 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h354
  have _h352 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact212 («conditional_rule.product-finite» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact175 : ¬(Countable (sp2)) :=
  have _h357 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h359 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h359
  have h360 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h360
  have _h358 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact201 («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact176 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic140 _ _ _ Shared02.fact187 fact4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact177 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic140 _ _ _ Shared02.fact222 fact7 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h367 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h369 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h369
  have h370 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h370
  have _h368 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact217 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have h374 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h374
  have h375 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h375
  have _h373 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact200 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h379 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h379
  have h380 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h380
  have _h378 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact199 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(FirstCountableTopology (sp2)) :=
  have h384 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h384
  have h385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h385
  have _h383 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact194 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact182 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact15 Shared01.fact15 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact183 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic140 _ _ _ Shared02.fact188 fact182 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact184 : FrechetUrysohnSpace (sp2) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)))
private theorem fact185 : SequentialSpace (sp2) :=
  propLogic187 _ _ _ _ _ _ _ _ _ Shared02.fact203 fact64 fact38 fact18 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact186 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic157 _ _ _ _ _ _ _ Shared02.fact189 Shared02.fact191 Shared02.fact204 fact27 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact187 : TopologyByExample.RadialSpace (sp2) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact188 : SeqCompactSpace (sp2) :=
  propLogic140 _ _ _ Shared02.fact221 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact189 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h402 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h404 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h404
  have h405 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h405
  have _h403 : Nonempty (Circle × Circle) := inferInstance
  propLogic96 _ _ _ Shared02.fact215 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact190 : T2Space (sp2) :=
  propLogic140 _ _ _ Shared02.fact191 fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact191 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic41 _ _ _ fact190 fact188 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact192 : ¬(PerfectlyNormalSpace (sp2)) :=
  have h413 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h413
  have h414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h414
  have _h412 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact219 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact193 : T1Space (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact40 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact194 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h421 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic77 _ _ Shared01.fact26 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact195 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ Shared02.fact219 fact193 fact18 fact194 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact196 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic4 _ _ _ fact190 fact195 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact197 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h426 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h428 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h428
  have h429 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h429
  have _h427 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared02.fact216 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h432 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h434 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h434
  have h435 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h435
  have _h433 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact206 («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h438 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h440 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h440
  have h441 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h441
  have _h439 : Nonempty (Circle × Circle) := inferInstance
  propLogic94 _ _ _ fact57 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact200 : ¬(ExtremallyDisconnected (sp2)) :=
  have h445 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h445
  have h446 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h446
  have _h444 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact211 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact201 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h449 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h451 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h451
  have h452 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h452
  have _h450 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared02.fact213 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact202 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h455 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h457 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h457
  have h458 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h458
  have _h456 : Nonempty (Circle × Circle) := inferInstance
  propLogic162 _ _ _ _ _ Shared02.fact189 Shared02.fact218 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact203 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h461 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h463 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h463
  have h464 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h464
  have _h462 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact208 («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact204 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h467 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h469 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h469
  have h470 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h470
  have _h468 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact209 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact205 : ¬(PreconnectedSpace (sp2)) :=
  have _h473 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h475
  have h476 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h476
  have _h474 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact197 («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact206 : CompactSpace (sp2) :=
  propLogic140 _ _ _ Shared02.fact189 fact64 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact207 : ¬(Finite (sp4)) :=
  have _h481 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h483 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h483
  have h484 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h484
  have _h482 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact208 : ¬(Countable (sp4)) :=
  have _h487 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h489 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h489
  have h490 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h490
  have _h488 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact209 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h493 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h495 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h495
  have h496 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h496
  have _h494 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact210 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h499 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h501 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h501
  have h502 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h502
  have _h500 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h505 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h507 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h507
  have h508 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h508
  have _h506 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have h512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h512
  have h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h513
  have _h511 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact155 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact213 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h517 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h517
  have h518 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h518
  have _h516 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact158 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact214 : ¬(FirstCountableTopology (sp4)) :=
  have h522 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h522
  have h523 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h523
  have _h521 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact168 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact215 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact138 fact182 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact216 : FrechetUrysohnSpace (sp4) :=
  propLogic7 _ _ fact215 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)))
private theorem fact217 : SequentialSpace (sp4) :=
  propLogic187 _ _ _ _ _ _ _ _ _ Shared02.fact159 fact64 fact38 fact18 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact218 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic157 _ _ _ _ _ _ _ Shared02.fact139 Shared02.fact140 Shared02.fact160 fact27 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact219 : TopologyByExample.RadialSpace (sp4) :=
  propLogic7 _ _ fact216 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact220 : SeqCompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact157 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact221 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h538 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h540 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h540
  have h541 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h541
  have _h539 : Nonempty (Circle × Circle) := inferInstance
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact222 : T2Space (sp4) :=
  propLogic140 _ _ _ Shared02.fact140 fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic41 _ _ _ fact222 fact220 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact224 : ¬(PerfectlyNormalSpace (sp4)) :=
  have h549 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h549
  have h550 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h550
  have _h548 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact172 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact225 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ Shared02.fact172 fact193 fact18 fact194 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic4 _ _ _ fact222 fact225 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact227 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h557 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h559 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h559
  have h560 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h560
  have _h558 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared02.fact169 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h564 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h565 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic145 _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h567 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h569 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h569
  have h570 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h570
  have _h568 : Nonempty (Circle × Circle) := inferInstance
  propLogic94 _ _ _ fact228 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h573 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h575 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h575
  have h576 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h576
  have _h574 : Nonempty (Circle × Circle) := inferInstance
  propLogic94 _ _ _ fact57 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact231 : ¬(ExtremallyDisconnected (sp4)) :=
  have h580 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h580
  have h581 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h581
  have _h579 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared02.fact165 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact232 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h584 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h586 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h586
  have h587 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h587
  have _h585 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared02.fact167 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact233 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h590 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h592 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h592
  have h593 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h593
  have _h591 : Nonempty (Circle × Circle) := inferInstance
  propLogic162 _ _ _ _ _ Shared02.fact139 Shared02.fact170 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact234 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h596 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h598 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h598
  have h599 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h599
  have _h597 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact235 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact14 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact236 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact137 fact235 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact237 : ¬(PreconnectedSpace (sp4)) :=
  have _h606 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h608
  have h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h609
  have _h607 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared02.fact151 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact238 : CompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact139 fact64 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact239 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact240 : ¬(Countable (sp5)) :=
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact241 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact242 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact244 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact155 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared02.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact246 : ¬(FirstCountableTopology (sp5)) :=
  propLogic89 _ _ _ Shared02.fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : FrechetUrysohnSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact153 fact21 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : SequentialSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact159 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact249 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact160 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : TopologyByExample.RadialSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact154 fact30 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact251 : SeqCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact157 fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic97 _ _ _ Shared02.fact152 fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact172 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact143 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact256 : CompletelyNormalSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact144 fact49 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact169 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic94 _ _ _ fact228 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic89 _ _ _ Shared02.fact165 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact167 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared02.fact139 fact64 Shared02.fact170 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact137 fact235 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact265 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact138 fact182 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(PreconnectedSpace (sp5)) :=
  have _h668 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h670 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h670
  have h671 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h671
  have _h669 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact267 : CompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact139 fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact268 : T2Space (sp5) :=
  propLogic90 _ _ _ Shared02.fact140 fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact269 : ¬(Finite (Circle × Circle)) :=
  have _h679 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h680 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic145 _ _ Shared01.fact16 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact270 : ¬(Finite (sp7)) :=
  propLogic166 _ _ fact269 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(Countable (Circle × Circle)) :=
  have _h685 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h686 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic145 _ _ Shared01.fact18 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact272 : ¬(Countable (sp7)) :=
  propLogic166 _ _ fact271 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact273 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic188 _ _ fact4 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact274 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic188 _ _ fact7 fact7 («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact275 : TopologicalSpace.MetrizableSpace (sp7) :=
  propLogic188 _ _ fact45 fact45 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact276 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic188 _ _ fact12 fact12 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact277 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic188 _ _ fact15 fact15 («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact278 : FirstCountableTopology (sp7) :=
  propLogic188 _ _ fact18 fact18 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact279 : FrechetUrysohnSpace (sp7) :=
  propLogic188 _ _ fact21 fact21 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact280 : SequentialSpace (sp7) :=
  propLogic188 _ _ fact24 fact24 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact281 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic188 _ _ fact27 fact27 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact282 : TopologyByExample.RadialSpace (sp7) :=
  propLogic188 _ _ fact30 fact30 («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact283 : SeqCompactSpace (sp7) :=
  propLogic188 _ _ fact33 fact33 («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact284 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h713 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h714 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic182 _ _ Shared01.fact29 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic169 _ _ fact284 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact286 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic189 _ _ fact39 fact39 («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact287 : PerfectlyNormalSpace (sp7) :=
  propLogic188 _ _ fact42 fact42 («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact288 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic188 _ _ fact46 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact289 : CompletelyNormalSpace (sp7) :=
  propLogic188 _ _ fact49 fact49 («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact290 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic188 _ _ fact52 fact52 («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact291 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic166 _ _ fact228 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic166 _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact293 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h733 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic77 _ _ Shared01.fact28 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact294 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic166 _ _ fact293 («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact295 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h738 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h739 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic183 _ _ Shared01.fact30 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact296 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic166 _ _ fact295 («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact297 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic190 _ _ _ fact64 fact64 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact298 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact19 Shared01.fact19 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact299 : TopologyByExample.DyadicSpace (sp7) :=
  propLogic188 _ _ fact298 fact298 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact300 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic188 _ _ fact235 fact235 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact301 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic188 _ _ fact182 fact182 («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact302 : ¬(PreconnectedSpace (sp7)) :=
  have h754 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h754
  have h755 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h755
  have _h753 : Nonempty (Circle × Circle) := inferInstance
  have h757 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h757
  have h758 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h758
  have _h756 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact303 : CompactSpace (sp7) :=
  propLogic188 _ _ fact64 fact64 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact304 : T2Space (sp7) :=
  propLogic188 _ _ fact38 fact38 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact305 : ¬(Finite (sp8)) :=
  propLogic145 _ _ fact106 («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact306 : ¬(Countable unitInterval) :=
  propLogic22 _ _ _ fact110 fact115 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
private theorem fact307 : ¬(Countable (sp8)) :=
  propLogic145 _ _ fact306 («conditional_rule.sum-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact308 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic191 _ _ fact132 fact132 («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact309 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic191 _ _ fact136 fact136 («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact310 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic191 _ _ fact113 fact113 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact311 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic191 _ _ fact139 fact139 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact312 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic191 _ _ fact142 fact142 («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact313 : FirstCountableTopology (sp8) :=
  propLogic191 _ _ fact131 fact131 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact314 : FrechetUrysohnSpace (sp8) :=
  propLogic191 _ _ fact145 fact145 («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact315 : SequentialSpace (sp8) :=
  propLogic191 _ _ fact147 fact147 («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact316 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic191 _ _ fact150 fact150 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact317 : TopologyByExample.RadialSpace (sp8) :=
  propLogic191 _ _ fact91 fact91 («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact318 : SeqCompactSpace (sp8) :=
  propLogic191 _ _ fact95 fact95 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact319 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic38 _ _ _ fact141 fact106 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem fact320 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic182 _ _ fact319 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact321 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic192 _ _ fact99 fact99 («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact322 : PerfectlyNormalSpace (sp8) :=
  propLogic191 _ _ fact156 fact156 («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact323 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic191 _ _ fact158 fact158 («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact324 : CompletelyNormalSpace (sp8) :=
  propLogic191 _ _ fact98 fact98 («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact325 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic191 _ _ fact149 fact149 («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact326 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic145 _ _ fact108 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic145 _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact328 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic22 _ _ _ fact112 fact116 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (unitInterval)))
private theorem fact329 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic145 _ _ fact328 («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact330 : RegularSpace unitInterval :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact331 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact332 : CompletelyRegularSpace unitInterval :=
  propLogic18 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
private theorem fact333 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic9 _ _ _ _ fact332 fact114 fact319 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)))
private theorem fact334 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic145 _ _ fact333 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h825 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h824 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic193 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact93 fact93 fact90 fact90 h825
    exact h824
private theorem fact336 : TopologyByExample.DyadicSpace (sp8) :=
  propLogic191 _ _ fact141 fact141 («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact337 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic2 _ _ _ fact93 fact113 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem fact338 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic191 _ _ fact337 fact337 («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact339 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem fact340 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic191 _ _ fact339 fact339 («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact341 : ¬(PreconnectedSpace (sp8)) :=
  have _h837 : Nonempty unitInterval := inferInstance
  have _h838 : Nonempty unitInterval := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact342 : CompactSpace (sp8) :=
  propLogic191 _ _ fact93 fact93 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact343 : T2Space (sp8) :=
  propLogic191 _ _ fact114 fact114 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact344 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem fact345 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ fact344 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact346 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ fact345 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact347 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem fact348 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic32 _ _ fact347 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact349 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic0 _ _ fact348 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact350 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact351 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic32 _ _ fact347 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact352 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact353 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact354 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem fact355 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact356 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact357 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic7 _ _ fact356 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact358 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic18 _ _ _ fact355 fact357 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact359 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic22 _ _ _ fact358 fact344 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact360 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact361 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ _ fact356 fact355 fact348 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact362 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic50 _ _ _ _ _ fact356 fact355 fact360 fact348 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact363 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic34 _ _ fact347 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact364 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact365 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic50 _ _ _ _ _ fact356 fact355 fact360 fact348 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact366 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic51 _ _ _ fact347 fact355 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact367 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic38 _ _ _ fact354 fact346 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact368 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ _ fact355 fact351 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact369 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact370 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic26 _ _ _ _ fact356 fact355 fact366 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact371 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem fact372 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ fact345 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact373 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic16 _ _ _ fact371 fact372 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact374 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact375 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact355 fact374 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact376 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic22 _ _ _ fact371 fact375 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact377 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic2 _ _ _ fact356 fact355 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact378 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact379 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic9 _ _ _ _ fact378 fact355 fact367 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h909 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h908 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) fact351 h909
  exact h908
private theorem fact381 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic22 _ _ _ fact360 fact353 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact382 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ fact362 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact383 : ¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact149 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact384 : ¬(SecondCountableTopology (sp0)) :=
  propLogic77 _ _ fact383 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact385 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact384 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact386 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact155 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact387 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic88 _ _ fact386 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact388 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact387 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact389 : ¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact390 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic88 _ _ fact389 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact391 : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact141 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact392 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic88 _ _ fact391 («conditional_rule.uniform-cone-weight-at-most-c» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact393 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact394 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic77 _ _ fact393 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact395 : ¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared02.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact396 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ fact395 («conditional_rule.uniform-cone-countable-chain-condition» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact397 : ¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact398 : ¬(FirstCountableTopology (sp0)) :=
  propLogic88 _ _ fact397 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact399 : TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact138 Shared02.fact188 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact400 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic78 _ _ fact399 («conditional_rule.uniform-cone-corson-compact» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact401 : FrechetUrysohnSpace (sp0) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact402 : SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact159 Shared02.fact203 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact403 : SequentialSpace (sp0) :=
  propLogic78 _ _ fact402 («conditional_rule.uniform-cone-sequential» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact404 : CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact139 Shared02.fact189 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact405 : T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact140 Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact406 : TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact160 Shared02.fact204 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact407 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic152 _ _ _ _ fact404 fact405 fact406 («conditional_rule.uniform-cone-countable-tightness» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact408 : TopologyByExample.RadialSpace (sp0) :=
  propLogic7 _ _ fact401 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact409 : SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic65 _ _ _ Shared02.fact157 Shared02.fact221 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact410 : SeqCompactSpace (sp0) :=
  propLogic78 _ _ fact409 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact411 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have h972 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h972
  have _h971 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) := inferInstance
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact412 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic68 _ _ _ Shared02.fact152 Shared02.fact198 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact413 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic88 _ _ fact412 («conditional_rule.uniform-cone-contains-beta-nat» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact414 : ¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact172 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact415 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic88 _ _ fact414 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact416 : T2Space (sp0) :=
  propLogic7 _ _ fact405 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact417 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic69 _ _ fact414 («conditional_rule.uniform-cone-not-completely-normal» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact418 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic4 _ _ _ fact416 fact417 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact419 : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact169 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact420 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic88 _ _ fact419 («conditional_rule.uniform-cone-hereditarily-separable» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact421 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h994 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h994
  have _h993 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h998 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h998
  have _h997 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact423 : ¬(TopologyByExample.FSpace (sp0)) :=
  have h1003 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1003
  have _h1002 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact424 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic12 _ _ fact423 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact425 : ¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic63 _ _ _ Shared02.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact426 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic77 _ _ fact425 («conditional_rule.uniform-cone-not-linearly-orderable» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact427 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact428 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic61 _ _ _ Shared02.fact209 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact429 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic88 _ _ fact428 («conditional_rule.uniform-cone-eberlein-compact» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact430 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
private theorem fact431 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact432 : CompactSpace (sp0) :=
  have h1022 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1022
  have _h1021 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) := inferInstance
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))
-- 0011011111111101111000000000: sum(sum(double-arrow, torus), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(Finite (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(Countable (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SequentialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), @OrderTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) := ⟨fact1, fact3, fact6, fact9, fact11, fact14, fact17, fact20, fact23, fact26, fact29, fact32, fact35, fact37, fact41, fact44, fact48, fact51, fact54, fact56, fact59, fact61, fact63, fact68, fact70, fact72, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) = (fun i ↦ (507884 : Nat).testBit i.val) :=
  Core.mk_realises 507884 (dec_false fact1) (dec_false fact3) (dec_true fact6) (dec_true fact9) (dec_false fact11) (dec_true fact14) (dec_true fact17) (dec_true fact20) (dec_true fact23) (dec_true fact26) (dec_true fact29) (dec_true fact32) (dec_true fact35) (dec_true fact37) (dec_false fact41) (dec_true fact44) (dec_true fact48) (dec_true fact51) (dec_true fact54) (dec_false fact56) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (507884 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), inferInstance, ⟨fact76, fact78⟩, realises28⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact92, fact96, fact97, fact100, fact101, fact102, fact103, fact104, fact109, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact92) (dec_true fact96) (dec_true fact97) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact109) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact127, fact128⟩, realises80⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact129, fact130, fact133, fact137, fact138, fact140, fact143, fact144, fact146, fact148, fact151, fact152, fact153, fact154, fact155, fact157, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact129) (dec_false fact130) (dec_true fact133) (dec_true fact137) (dec_false fact138) (dec_true fact140) (dec_true fact143) (dec_true fact144) (dec_true fact146) (dec_true fact148) (dec_true fact151) (dec_true fact152) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_true fact157) (dec_true fact159) (dec_true fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact172, fact173⟩, realises84⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact184, fact185, fact186, fact187, fact188, fact189, fact191, fact192, fact196, fact195, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact183, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact191) (dec_false fact192) (dec_false fact196) (dec_false fact195) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact183) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact206, fact190⟩, realises97⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact224, fact226, fact225, fact227, fact229, fact230, fact231, fact232, fact233, fact234, fact236, fact215, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_false fact223) (dec_false fact224) (dec_false fact226) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact236) (dec_true fact215) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact238, fact222⟩, realises108⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact267, fact268⟩, realises111⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact270, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact294, fact296, fact297, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact270) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact303, fact304⟩, realises124⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨fact305, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact329, fact334, fact335, fact336, fact338, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false fact305) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact329) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_true fact338) (dec_true fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact342, fact343⟩, realises125⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact346, fact350, fact348, fact344, fact353, fact359, fact360, fact361, fact362, fact364, fact363, fact365, fact366, fact367, fact347, fact352, fact368, fact351, fact369, fact370, fact373, fact376, fact379, fact380, fact354, fact381, fact382, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact346) (dec_false fact350) (dec_false fact348) (dec_false fact344) (dec_false fact353) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact364) (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact347) (dec_false fact352) (dec_false fact368) (dec_false fact351) (dec_false fact369) (dec_false fact370) (dec_false fact373) (dec_false fact376) (dec_false fact379) (dec_false fact380) (dec_true fact354) (dec_false fact381) (dec_false fact382) (dec_true fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact356, fact355⟩, realises162⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact385, fact388, fact390, fact392, fact394, fact387, fact396, fact398, fact401, fact403, fact407, fact408, fact410, fact411, fact413, fact415, fact418, fact417, fact420, fact421, fact422, fact424, fact423, fact426, fact427, fact429, fact400, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false fact385) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact387) (dec_false fact396) (dec_false fact398) (dec_true fact401) (dec_true fact403) (dec_true fact407) (dec_true fact408) (dec_true fact410) (dec_true fact411) (dec_false fact413) (dec_false fact415) (dec_false fact418) (dec_false fact417) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact424) (dec_false fact423) (dec_false fact426) (dec_false fact427) (dec_false fact429) (dec_true fact400) (dec_true fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨fact432, fact416⟩, realises164⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact106, fact306, fact132, fact136, fact113, fact139, fact142, fact131, fact145, fact147, fact150, fact91, fact95, fact319, fact99, fact156, fact158, fact98, fact149, fact108, fact118, fact328, fact333, fact90, fact141, fact337, fact339, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact106) (dec_false fact306) (dec_true fact132) (dec_true fact136) (dec_true fact113) (dec_true fact139) (dec_true fact142) (dec_true fact131) (dec_true fact145) (dec_true fact147) (dec_true fact150) (dec_true fact91) (dec_true fact95) (dec_true fact319) (dec_false fact99) (dec_true fact156) (dec_true fact158) (dec_true fact98) (dec_true fact149) (dec_false fact108) (dec_false fact118) (dec_false fact328) (dec_false fact333) (dec_true fact90) (dec_true fact141) (dec_true fact337) (dec_true fact339) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact93, fact114⟩, realises174⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
