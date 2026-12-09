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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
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
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp2 := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)
private noncomputable abbrev sp3 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
private noncomputable abbrev sp4 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) × (Circle × Circle)
private noncomputable abbrev sp6 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp7 := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
private noncomputable abbrev sp8 := (Circle × Circle) ⊕ (Circle × Circle)
private noncomputable abbrev sp9 := unitInterval ⊕ unitInterval
private theorem fact0 : ¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact1 : ¬(Finite (sp2)) :=
  propLogic65 _ _ _ fact0 («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2 : ¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable (sp2)) :=
  propLogic65 _ _ _ fact2 («conditional_rule.sum-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact4 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic148 _ _ Shared03.fact42 Shared03.fact42 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
private theorem fact5 : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ Shared01.fact72 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact6 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ fact5 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact7 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact78 Shared03.fact78 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact8 : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact113 fact7 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic67 _ _ _ fact8 fact7 («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic65 _ _ _ fact10 («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact12 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact74 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact13 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact78 fact12 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact14 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ fact13 fact12 («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact15 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
private theorem fact16 : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic93 _ _ _ Shared01.fact83 fact15 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact17 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ _ fact16 fact15 («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact18 : FirstCountableTopology (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact41 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact19 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact88 fact18 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact20 : FirstCountableTopology (sp2) :=
  propLogic67 _ _ _ fact19 fact18 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact21 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact22 : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact96 fact21 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact23 : FrechetUrysohnSpace (sp2) :=
  propLogic67 _ _ _ fact22 fact21 («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact24 : SequentialSpace (Circle × Circle) :=
  propLogic156 _ _ _ _ _ Shared03.fact38 Shared03.fact40 Shared03.fact41 Shared03.fact75 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact25 : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact98 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact26 : SequentialSpace (sp2) :=
  propLogic67 _ _ _ fact25 fact24 («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact27 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic158 _ _ _ _ Shared03.fact38 Shared03.fact40 Shared03.fact61 Shared03.fact61 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact85 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic67 _ _ _ fact28 fact27 («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact30 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem fact31 : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact108 fact30 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact32 : TopologyByExample.RadialSpace (sp2) :=
  propLogic67 _ _ _ fact31 fact30 («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact33 : SeqCompactSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact76 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact112 fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact35 : SeqCompactSpace (sp2) :=
  propLogic67 _ _ _ fact34 fact33 («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact36 : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic99 _ _ _ Shared01.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact37 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic74 _ _ _ fact36 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact38 : T2Space (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact40 Shared03.fact40 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic2 _ _ _ fact38 fact33 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)))
private theorem fact40 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic100 _ _ _ Shared01.fact77 fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact41 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic70 _ _ _ fact40 fact39 («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact42 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic193 _ _ _ _ _ Shared03.fact38 Shared03.fact40 Shared03.fact43 Shared03.fact38 Shared03.fact40 Shared03.fact43 Shared03.fact59 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact43 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact107 fact42 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact44 : PerfectlyNormalSpace (sp2) :=
  propLogic67 _ _ _ fact43 fact42 («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact45 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact39 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem fact47 : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact102 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact48 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic67 _ _ _ fact47 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact49 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact50 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact76 fact49 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact51 : CompletelyNormalSpace (sp2) :=
  propLogic67 _ _ _ fact50 fact49 («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact52 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic194 _ _ _ Shared03.fact60 Shared03.fact59 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact53 : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact84 fact52 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact54 : TopologyByExample.HereditarilySeparableSpace (sp2) :=
  propLogic67 _ _ _ fact53 fact52 («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact55 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact111 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact56 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic65 _ _ _ fact55 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact57 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h118 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h119 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic149 _ _ Shared03.fact79 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact58 : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic97 _ _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic65 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact60 : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact61 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic65 _ _ _ fact60 («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic65 _ _ _ fact62 («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact64 : CompactSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact38 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact65 : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact74 fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h139 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic195 _ _ _ Shared03.fact38 Shared03.fact70 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact67 : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared01.fact74 fact64 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ fact65 fact64 fact67 («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic65 _ _ _ fact69 («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact71 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact72 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic65 _ _ _ fact71 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact73 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared01.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic65 _ _ _ fact73 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact75 : ¬(PreconnectedSpace (sp2)) :=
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
  propLogic73 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact76 : CompactSpace (sp2) :=
  propLogic67 _ _ _ fact65 fact64 («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact77 : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic93 _ _ _ Shared01.fact92 fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact78 : T2Space (sp2) :=
  propLogic67 _ _ _ fact77 fact38 («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact79 : ¬(Finite (sp4)) :=
  propLogic65 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact80 : ¬(Countable (sp4)) :=
  propLogic65 _ _ _ Shared03.fact95 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact81 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ Shared03.fact84 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic65 _ _ _ Shared03.fact83 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact88 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact84 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact111 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact85 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ Shared03.fact96 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact86 : ¬(FirstCountableTopology (sp4)) :=
  propLogic65 _ _ _ Shared03.fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact87 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact105 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact88 : ¬(SequentialSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact104 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact97 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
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
    have h193 : TopologyByExample.RadialSpace unitInterval := propLogic1 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact90 h194
    exact h193
private theorem fact92 : TopologyByExample.RadialSpace (sp4) :=
  propLogic67 _ _ _ Shared03.fact110 fact91 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact93 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem fact94 : CountablyCompactSpace unitInterval :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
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
    have h197 : SeqCompactSpace unitInterval := propLogic16 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact90 fact94 h200
    exact h197
private theorem fact96 : SeqCompactSpace (sp4) :=
  propLogic67 _ _ _ Shared03.fact107 fact95 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic74 _ _ _ Shared03.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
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
    have h206 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact90 h207
    exact h206
private theorem fact99 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic14 _ _ fact98 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic70 _ _ _ Shared03.fact86 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact101 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact94 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact102 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact87 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact103 : CompletelyNormalSpace (sp4) :=
  propLogic67 _ _ _ Shared03.fact85 fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact104 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact109 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact105 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact107 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic15 _ _ _ fact105 fact107 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ fact108 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact110 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem fact111 : T2Space unitInterval :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem fact112 : T1Space unitInterval :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
private theorem fact113 : T0Space unitInterval :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
private theorem fact114 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
private theorem fact115 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
private theorem fact116 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
private theorem fact117 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic26 _ _ _ fact113 fact116 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact119 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic65 _ _ _ Shared03.fact103 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact120 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact102 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h243 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h242 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic129 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact80 fact93 Shared03.fact81 fact90 h243
    exact h242
private theorem fact122 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact98 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact123 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact99 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact124 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact89 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact125 : ¬(PreconnectedSpace (sp4)) :=
  have _h251 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h252 : Nonempty unitInterval := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact126 : CompactSpace (sp4) :=
  propLogic67 _ _ _ Shared03.fact80 fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact127 : T2Space (sp4) :=
  propLogic67 _ _ _ Shared03.fact82 fact111 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact128 : ¬(Finite (sp7)) :=
  propLogic65 _ _ _ Shared01.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact129 : ¬(Countable (sp7)) :=
  propLogic65 _ _ _ Shared01.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact130 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact131 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic12 _ _ _ _ fact93 fact111 fact130 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)))
private theorem fact132 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ Shared01.fact72 fact131 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact133 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
private theorem fact134 : SecondCountableTopology unitInterval :=
  propLogic33 _ _ _ fact94 fact133 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic67 _ _ _ Shared01.fact113 fact135 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact138 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
private theorem fact139 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact78 fact138 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact140 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic33 _ _ _ fact93 fact110 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact141 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (unitInterval)))
private theorem fact142 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ _ Shared01.fact83 fact141 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact143 : FirstCountableTopology (sp7) :=
  propLogic67 _ _ _ Shared01.fact88 fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact144 : FrechetUrysohnSpace unitInterval :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem fact145 : FrechetUrysohnSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact96 fact144 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact146 : SequentialSpace unitInterval :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)))
private theorem fact147 : SequentialSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact98 fact146 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact148 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem fact149 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)))
private theorem fact150 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact85 fact149 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact151 : TopologyByExample.RadialSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact108 fact91 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact152 : SeqCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact112 fact95 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact153 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic74 _ _ _ Shared01.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact154 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic70 _ _ _ Shared01.fact77 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact155 : PerfectlyNormalSpace unitInterval :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact156 : PerfectlyNormalSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact107 fact155 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact157 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact158 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact102 fact157 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact159 : CompletelyNormalSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact76 fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact160 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact84 fact148 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact111 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic63 _ _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact163 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic65 _ _ _ Shared01.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact164 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h333 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h332 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic129 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared01.fact74 fact93 Shared01.fact75 fact90 h333
    exact h332
private theorem fact166 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact167 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact168 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact169 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact105 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(PreconnectedSpace (sp7)) := by
  have h343 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (PreconnectedSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : PreconnectedSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp7))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp7))
  have h340 : ¬(PreconnectedSpace (sp7)) := propLogic55 (PreconnectedSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (LocallyConnectedSpace (sp7)) fact165 fact169 h343
  exact h340
private theorem fact171 : CompactSpace (sp7) :=
  propLogic67 _ _ _ Shared01.fact74 fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact172 : T2Space (sp7) :=
  propLogic67 _ _ _ Shared01.fact92 fact111 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact173 : ¬(Finite (sp3)) :=
  have _h349 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h351 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h351
  have h352 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h352
  have _h350 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact197 («conditional_rule.product-finite» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact174 : ¬(Countable (sp3)) :=
  have _h355 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h357 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h357
  have h358 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h358
  have _h356 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact186 («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact175 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ Shared02.fact172 fact4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact176 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic144 _ _ _ Shared02.fact207 fact7 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact177 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h365 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h367 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h367
  have h368 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h368
  have _h366 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact202 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact178 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have h372 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h372
  have h373 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h373
  have _h371 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared02.fact185 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact179 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h377 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h377
  have h378 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h378
  have _h376 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared02.fact184 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(FirstCountableTopology (sp3)) :=
  have h382 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h382
  have h383 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h383
  have _h381 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared02.fact179 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact181 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact50 Shared03.fact50 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact182 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic144 _ _ _ Shared02.fact173 fact181 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact183 : FrechetUrysohnSpace (sp3) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact184 : SequentialSpace (sp3) :=
  propLogic196 _ _ _ _ _ _ _ _ _ Shared02.fact188 fact64 fact38 fact18 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact185 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic159 _ _ _ _ _ _ _ Shared02.fact174 Shared02.fact176 Shared02.fact189 fact27 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact186 : TopologyByExample.RadialSpace (sp3) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact187 : SeqCompactSpace (sp3) :=
  propLogic144 _ _ _ Shared02.fact206 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact188 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h400 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h402 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h402
  have h403 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h403
  have _h401 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ Shared02.fact200 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact189 : T2Space (sp3) :=
  propLogic144 _ _ _ Shared02.fact176 fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact190 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact189 fact187 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact191 : ¬(PerfectlyNormalSpace (sp3)) :=
  have h411 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h411
  have h412 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h412
  have _h410 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared02.fact204 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact192 : T1Space (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact77 Shared03.fact77 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact193 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h419 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic80 _ _ Shared03.fact52 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact194 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic160 _ _ _ _ _ _ _ _ _ Shared02.fact204 fact192 fact18 fact193 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact195 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic8 _ _ _ fact189 fact194 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact196 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h424 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h426 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h426
  have h427 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h427
  have _h425 : Nonempty (Circle × Circle) := inferInstance
  propLogic147 _ _ _ Shared02.fact201 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h430 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h432 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h432
  have h433 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h433
  have _h431 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact191 («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h436 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h438 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h438
  have h439 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h439
  have _h437 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact57 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact199 : ¬(ExtremallyDisconnected (sp3)) :=
  have h443 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h443
  have h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h444
  have _h442 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared02.fact196 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact200 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h447 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h449 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h449
  have h450 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h450
  have _h448 : Nonempty (Circle × Circle) := inferInstance
  propLogic147 _ _ _ Shared02.fact198 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact201 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h453 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h455 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h455
  have h456 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h456
  have _h454 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ _ _ Shared02.fact174 Shared02.fact203 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact202 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h459 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h461 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h461
  have h462 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h462
  have _h460 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact193 («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact203 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h465 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h467 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h467
  have h468 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h468
  have _h466 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact194 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact204 : ¬(PreconnectedSpace (sp3)) :=
  have _h471 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h473 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h473
  have h474 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h474
  have _h472 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact182 («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact205 : CompactSpace (sp3) :=
  propLogic144 _ _ _ Shared02.fact174 fact64 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact206 : ¬(Finite (sp1)) :=
  propLogic65 _ _ _ Shared00.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact207 : ¬(Countable (sp1)) :=
  propLogic65 _ _ _ Shared00.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact208 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ Shared00.fact68 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact209 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic65 _ _ _ Shared00.fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact213 : ¬(FirstCountableTopology (sp1)) :=
  propLogic65 _ _ _ Shared00.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : FrechetUrysohnSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact79 Shared02.fact187 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact215 : SequentialSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact85 Shared02.fact188 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact216 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact86 Shared02.fact189 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact217 : TopologyByExample.RadialSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact80 Shared02.fact205 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact218 : SeqCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact83 Shared02.fact206 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic74 _ _ _ Shared00.fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic70 _ _ _ Shared00.fact78 Shared02.fact183 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact98 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact222 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact69 Shared02.fact175 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : CompletelyNormalSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact70 Shared02.fact177 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact224 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact95 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact225 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact191 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact226 : ZeroDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact73 Shared02.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact227 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic65 _ _ _ Shared00.fact91 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact228 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact93 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact229 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared00.fact65 Shared02.fact174 Shared00.fact96 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact230 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact88 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact231 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact194 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact232 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact64 Shared02.fact173 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact233 : ¬(PreconnectedSpace (sp1)) :=
  have _h533 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h534 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact234 : CompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact65 Shared02.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact235 : T2Space (sp1) :=
  propLogic67 _ _ _ Shared00.fact66 Shared02.fact176 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact236 : ¬(Finite (sp5)) :=
  have _h541 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h543 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h543
  have h544 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h544
  have _h542 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact89 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact237 : ¬(Countable (sp5)) :=
  have _h547 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h549 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h549
  have h550 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h550
  have _h548 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact238 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h553 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h555 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h555
  have h556 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h556
  have _h554 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact239 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h559 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h561 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h561
  have h562 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h562
  have _h560 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact67 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact240 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h565 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h567 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h567
  have h568 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h568
  have _h566 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact97 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact241 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have h572 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h572
  have h573 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h573
  have _h571 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared00.fact81 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact242 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h577 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h577
  have h578 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h578
  have _h576 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared00.fact84 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(FirstCountableTopology (sp5)) :=
  have h582 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h582
  have h583 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h583
  have _h581 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared00.fact94 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact244 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic144 _ _ _ Shared00.fact64 fact181 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : FrechetUrysohnSpace (sp5) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact246 : SequentialSpace (sp5) :=
  propLogic196 _ _ _ _ _ _ _ _ _ Shared00.fact85 fact64 fact38 fact18 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic159 _ _ _ _ _ _ _ Shared00.fact65 Shared00.fact66 Shared00.fact86 fact27 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : TopologyByExample.RadialSpace (sp5) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact249 : SeqCompactSpace (sp5) :=
  propLogic144 _ _ _ Shared00.fact83 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h598 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h600 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h600
  have h601 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h601
  have _h599 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ Shared00.fact92 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact251 : T2Space (sp5) :=
  propLogic144 _ _ _ Shared00.fact66 fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic2 _ _ _ fact251 fact249 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact253 : ¬(PerfectlyNormalSpace (sp5)) :=
  have h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h609
  have h610 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h610
  have _h608 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared00.fact98 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic160 _ _ _ _ _ _ _ _ _ Shared00.fact98 fact192 fact18 fact193 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic8 _ _ _ fact251 fact254 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact256 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h617 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h619 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h619
  have h620 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h620
  have _h618 : Nonempty (Circle × Circle) := inferInstance
  propLogic147 _ _ _ Shared00.fact95 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h624 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h625 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic149 _ _ Shared03.fact73 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact258 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h627 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h629 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h629
  have h630 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h630
  have _h628 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact257 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h633 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h635 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h635
  have h636 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h636
  have _h634 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact57 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(ExtremallyDisconnected (sp5)) :=
  have h640 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h640
  have h641 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h641
  have _h639 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ _ Shared00.fact91 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h644 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h646 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h646
  have h647 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h647
  have _h645 : Nonempty (Circle × Circle) := inferInstance
  propLogic147 _ _ _ Shared00.fact93 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h650 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h652 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h652
  have h653 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h653
  have _h651 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ _ _ Shared00.fact65 Shared00.fact96 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h656 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h658 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h658
  have h659 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h659
  have _h657 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact49 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact265 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic144 _ _ _ Shared00.fact63 fact264 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(PreconnectedSpace (sp5)) :=
  have _h666 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h668 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h668
  have h669 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h669
  have _h667 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact77 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact267 : CompactSpace (sp5) :=
  propLogic144 _ _ _ Shared00.fact65 fact64 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact268 : ¬(Finite (sp6)) :=
  propLogic92 _ _ _ Shared00.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact269 : ¬(Countable (sp6)) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact270 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic92 _ _ _ Shared00.fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact273 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(FirstCountableTopology (sp6)) :=
  propLogic92 _ _ _ Shared00.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact276 : FrechetUrysohnSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact79 fact21 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact277 : SequentialSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact85 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact278 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact86 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.RadialSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact80 fact30 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact280 : SeqCompactSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact83 fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact281 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic99 _ _ _ Shared00.fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact282 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic100 _ _ _ Shared00.fact78 fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact283 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact98 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact284 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact69 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact285 : CompletelyNormalSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact70 fact49 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact286 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact95 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic97 _ _ _ fact257 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic97 _ _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact289 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic92 _ _ _ Shared00.fact91 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact290 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact93 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact291 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ Shared00.fact65 fact64 Shared00.fact96 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact292 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact293 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact63 fact264 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact294 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact64 fact181 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact295 : ¬(PreconnectedSpace (sp6)) :=
  have _h728 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h730 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h730
  have h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h731
  have _h729 : Nonempty (Circle × Circle) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact296 : CompactSpace (sp6) :=
  propLogic93 _ _ _ Shared00.fact65 fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact297 : T2Space (sp6) :=
  propLogic93 _ _ _ Shared00.fact66 fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact298 : ¬(Finite (Circle × Circle)) :=
  have _h739 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h740 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic149 _ _ Shared03.fact51 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact299 : ¬(Finite (sp8)) :=
  propLogic176 _ _ fact298 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact300 : ¬(Countable (Circle × Circle)) :=
  have _h745 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h746 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic149 _ _ Shared03.fact54 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact301 : ¬(Countable (sp8)) :=
  propLogic176 _ _ fact300 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact302 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic197 _ _ fact4 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact303 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic197 _ _ fact7 fact7 («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact304 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic197 _ _ fact45 fact45 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact305 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic197 _ _ fact12 fact12 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact306 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic197 _ _ fact15 fact15 («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact307 : FirstCountableTopology (sp8) :=
  propLogic197 _ _ fact18 fact18 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact308 : FrechetUrysohnSpace (sp8) :=
  propLogic197 _ _ fact21 fact21 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact309 : SequentialSpace (sp8) :=
  propLogic197 _ _ fact24 fact24 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact310 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic197 _ _ fact27 fact27 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact311 : TopologyByExample.RadialSpace (sp8) :=
  propLogic197 _ _ fact30 fact30 («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact312 : SeqCompactSpace (sp8) :=
  propLogic197 _ _ fact33 fact33 («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact313 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h773 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h774 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic191 _ _ Shared03.fact66 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
private theorem fact314 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic179 _ _ fact313 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact315 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic198 _ _ fact39 fact39 («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact316 : PerfectlyNormalSpace (sp8) :=
  propLogic197 _ _ fact42 fact42 («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact317 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic197 _ _ fact46 fact46 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact318 : CompletelyNormalSpace (sp8) :=
  propLogic197 _ _ fact49 fact49 («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact319 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic197 _ _ fact52 fact52 («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic176 _ _ fact257 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic176 _ _ fact57 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact322 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h793 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic80 _ _ Shared03.fact65 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact323 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic176 _ _ fact322 («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact324 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h798 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h799 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic192 _ _ Shared03.fact67 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact325 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic176 _ _ fact324 («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact326 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic199 _ _ _ fact64 fact64 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact327 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic148 _ _ Shared03.fact55 Shared03.fact55 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact328 : TopologyByExample.DyadicSpace (sp8) :=
  propLogic197 _ _ fact327 fact327 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact329 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic197 _ _ fact264 fact264 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact330 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic197 _ _ fact181 fact181 («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact331 : ¬(PreconnectedSpace (sp8)) :=
  have h814 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h814
  have h815 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h815
  have _h813 : Nonempty (Circle × Circle) := inferInstance
  have h817 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h817
  have h818 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h818
  have _h816 : Nonempty (Circle × Circle) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact332 : CompactSpace (sp8) :=
  propLogic197 _ _ fact64 fact64 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact333 : T2Space (sp8) :=
  propLogic197 _ _ fact38 fact38 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact334 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact335 : ¬(Finite (sp9)) :=
  propLogic149 _ _ fact334 («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact336 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
private theorem fact337 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem fact338 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact339 : ¬(Countable unitInterval) :=
  propLogic5 _ _ _ fact336 fact338 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
private theorem fact340 : ¬(Countable (sp9)) :=
  propLogic149 _ _ fact339 («conditional_rule.sum-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact341 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic200 _ _ fact131 fact131 («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact342 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic200 _ _ fact135 fact135 («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact343 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic200 _ _ fact110 fact110 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact344 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic200 _ _ fact138 fact138 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact345 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic200 _ _ fact141 fact141 («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact346 : FirstCountableTopology (sp9) :=
  propLogic200 _ _ fact130 fact130 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact347 : FrechetUrysohnSpace (sp9) :=
  propLogic200 _ _ fact144 fact144 («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact348 : SequentialSpace (sp9) :=
  propLogic200 _ _ fact146 fact146 («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact349 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic200 _ _ fact149 fact149 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact350 : TopologyByExample.RadialSpace (sp9) :=
  propLogic200 _ _ fact91 fact91 («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact351 : SeqCompactSpace (sp9) :=
  propLogic200 _ _ fact95 fact95 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact352 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic58 _ _ _ fact140 fact334 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem fact353 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic191 _ _ fact352 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact354 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic201 _ _ fact99 fact99 («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact355 : PerfectlyNormalSpace (sp9) :=
  propLogic200 _ _ fact155 fact155 («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact356 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic200 _ _ fact157 fact157 («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact357 : CompletelyNormalSpace (sp9) :=
  propLogic200 _ _ fact98 fact98 («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact358 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic200 _ _ fact148 fact148 («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact359 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic149 _ _ fact108 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic149 _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact361 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic28 _ _ _ fact111 fact116 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (unitInterval)))
private theorem fact362 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic149 _ _ fact361 («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact363 : RegularSpace unitInterval :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact364 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact365 : CompletelyRegularSpace unitInterval :=
  propLogic13 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
private theorem fact366 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic24 _ _ _ _ fact365 fact111 fact352 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)))
private theorem fact367 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic149 _ _ fact366 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h887 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h886 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic202 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) fact93 fact93 fact90 fact90 h887
    exact h886
private theorem fact369 : TopologyByExample.DyadicSpace (sp9) :=
  propLogic200 _ _ fact140 fact140 («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact370 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic33 _ _ _ fact93 fact110 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem fact371 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic200 _ _ fact370 fact370 («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact372 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem fact373 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic200 _ _ fact372 fact372 («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact374 : ¬(PreconnectedSpace (sp9)) :=
  have _h899 : Nonempty unitInterval := inferInstance
  have _h900 : Nonempty unitInterval := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact375 : CompactSpace (sp9) :=
  propLogic200 _ _ fact93 fact93 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact376 : T2Space (sp9) :=
  propLogic200 _ _ fact111 fact111 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact377 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem fact378 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact379 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact380 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem fact381 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic32 _ _ fact380 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact382 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact381 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact383 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact384 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic32 _ _ fact380 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact385 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact386 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact387 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem fact388 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact389 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact390 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact391 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic13 _ _ _ fact388 fact390 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact392 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact391 fact377 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact393 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact394 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic25 _ _ _ _ fact389 fact388 fact381 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact395 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic53 _ _ _ _ _ fact389 fact388 fact393 fact381 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact396 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic40 _ _ fact380 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact397 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact398 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic53 _ _ _ _ _ fact389 fact388 fact393 fact381 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact399 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic42 _ _ _ fact380 fact388 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact400 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic58 _ _ _ fact387 fact379 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact401 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact388 fact384 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact402 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact403 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic43 _ _ _ _ fact389 fact388 fact399 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact404 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem fact405 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact406 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic11 _ _ _ fact404 fact405 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact407 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact408 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic19 _ _ _ fact388 fact407 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact409 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact404 fact408 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact410 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic33 _ _ _ fact389 fact388 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact411 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact412 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic24 _ _ _ _ fact411 fact388 fact400 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h971 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h970 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) fact384 h971
  exact h970
private theorem fact414 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact393 fact386 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact415 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact395 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact416 : ¬(SecondCountableTopology (sp1)) :=
  propLogic65 _ _ _ Shared00.fact75 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact417 : ¬(SecondCountableTopology (sp0)) :=
  propLogic80 _ _ fact416 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp1)))
private theorem fact418 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact419 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic91 _ _ fact211 («conditional_rule.uniform-cone-separable» (X := (sp1)))
private theorem fact420 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact421 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic91 _ _ fact208 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp1)))
private theorem fact422 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic91 _ _ fact209 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp1)))
private theorem fact423 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic80 _ _ fact210 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp1)))
private theorem fact424 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ fact212 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp1)))
private theorem fact425 : ¬(FirstCountableTopology (sp0)) :=
  propLogic91 _ _ fact213 («conditional_rule.uniform-cone-first-countable» (X := (sp1)))
private theorem fact426 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic81 _ _ fact232 («conditional_rule.uniform-cone-corson-compact» (X := (sp1)))
private theorem fact427 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact428 : SequentialSpace (sp0) :=
  propLogic81 _ _ fact215 («conditional_rule.uniform-cone-sequential» (X := (sp1)))
private theorem fact429 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic162 _ _ _ _ fact234 fact235 fact216 («conditional_rule.uniform-cone-countable-tightness» (X := (sp1)))
private theorem fact430 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact431 : SeqCompactSpace (sp0) :=
  propLogic81 _ _ fact218 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp1)))
private theorem fact432 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have h1010 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1010
  have _h1009 : Nonempty (sp1) := inferInstance
  propLogic94 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp1)))
private theorem fact433 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic91 _ _ fact220 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp1)))
private theorem fact434 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic91 _ _ fact221 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp1)))
private theorem fact435 : T2Space (sp0) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp1)))
private theorem fact436 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic71 _ _ fact221 («conditional_rule.uniform-cone-not-completely-normal» (X := (sp1)))
private theorem fact437 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact435 fact436 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact438 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic91 _ _ fact224 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp1)))
private theorem fact439 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h1026 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1026
  have _h1025 : Nonempty (sp1) := inferInstance
  propLogic73 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp1)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h1030 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1030
  have _h1029 : Nonempty (sp1) := inferInstance
  propLogic73 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp1)))
private theorem fact441 : ¬(TopologyByExample.FSpace (sp0)) :=
  have h1035 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1035
  have _h1034 : Nonempty (sp1) := inferInstance
  propLogic73 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp1)))
private theorem fact442 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact443 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic80 _ _ fact206 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp1)))
private theorem fact444 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic80 _ _ fact230 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp1)))
private theorem fact445 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic91 _ _ fact231 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp1)))
private theorem fact446 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic94 _ («conditional_rule.uniform-cone-path-connected» (X := (sp1)))
private theorem fact447 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact448 : CompactSpace (sp0) :=
  have h1050 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1050
  have _h1049 : Nonempty (sp1) := inferInstance
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp1)))
private theorem fact449 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem fact450 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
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
theorem witness81 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact92, fact96, fact97, fact100, fact101, fact102, fact103, fact104, fact109, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact92) (dec_true fact96) (dec_true fact97) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact109) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact126, fact127⟩, realises81⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact128, fact129, fact132, fact136, fact137, fact139, fact142, fact143, fact145, fact147, fact150, fact151, fact152, fact153, fact154, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact128) (dec_false fact129) (dec_true fact132) (dec_true fact136) (dec_false fact137) (dec_true fact139) (dec_true fact142) (dec_true fact143) (dec_true fact145) (dec_true fact147) (dec_true fact150) (dec_true fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_true fact156) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact171, fact172⟩, realises85⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact183, fact184, fact185, fact186, fact187, fact188, fact190, fact191, fact195, fact194, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact182, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_false fact190) (dec_false fact191) (dec_false fact195) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact182) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact205, fact189⟩, realises98⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact234, fact235⟩, realises106⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact245, fact246, fact247, fact248, fact249, fact250, fact252, fact253, fact255, fact254, fact256, fact258, fact259, fact260, fact261, fact262, fact263, fact265, fact244, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_false fact252) (dec_false fact253) (dec_false fact255) (dec_false fact254) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact265) (dec_true fact244) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact267, fact251⟩, realises109⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact296, fact297⟩, realises112⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact299, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact323, fact325, fact326, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact299) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact332, fact333⟩, realises125⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨fact335, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact362, fact367, fact368, fact369, fact371, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false fact335) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_true fact350) (dec_true fact351) (dec_true fact353) (dec_false fact354) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact362) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact371) (dec_true fact373) (dec_false fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact375, fact376⟩, realises126⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact379, fact383, fact381, fact377, fact386, fact392, fact393, fact394, fact395, fact397, fact396, fact398, fact399, fact400, fact380, fact385, fact401, fact384, fact402, fact403, fact406, fact409, fact412, fact413, fact387, fact414, fact415, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact379) (dec_false fact383) (dec_false fact381) (dec_false fact377) (dec_false fact386) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact397) (dec_false fact396) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_true fact380) (dec_false fact385) (dec_false fact401) (dec_false fact384) (dec_false fact402) (dec_false fact403) (dec_false fact406) (dec_false fact409) (dec_false fact412) (dec_false fact413) (dec_true fact387) (dec_false fact414) (dec_false fact415) (dec_true fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact389, fact388⟩, realises165⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact418, fact420, fact421, fact422, fact423, fact419, fact424, fact425, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact437, fact436, fact438, fact439, fact440, fact442, fact441, fact443, fact444, fact445, fact426, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact419) (dec_false fact424) (dec_false fact425) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact437) (dec_false fact436) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact442) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact426) (dec_true fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨fact448, fact435⟩, realises167⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact334, fact339, fact131, fact135, fact110, fact138, fact141, fact130, fact144, fact146, fact149, fact91, fact95, fact352, fact99, fact155, fact157, fact98, fact148, fact108, fact117, fact361, fact366, fact90, fact140, fact370, fact372, fact450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact334) (dec_false fact339) (dec_true fact131) (dec_true fact135) (dec_true fact110) (dec_true fact138) (dec_true fact141) (dec_true fact130) (dec_true fact144) (dec_true fact146) (dec_true fact149) (dec_true fact91) (dec_true fact95) (dec_true fact352) (dec_false fact99) (dec_true fact155) (dec_true fact157) (dec_true fact98) (dec_true fact148) (dec_false fact108) (dec_false fact117) (dec_false fact361) (dec_false fact366) (dec_true fact90) (dec_true fact140) (dec_true fact370) (dec_true fact372) (dec_true fact450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact93, fact111⟩, realises177⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
