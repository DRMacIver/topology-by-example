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
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact1 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ fact0 («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2 : ¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared01.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ fact2 («conditional_rule.sum-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact4 : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact290 Shared03.fact319 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact5 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ fact4 Shared03.fact319 («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact6 : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact117 Shared03.fact336 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact7 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic100 _ _ _ fact6 Shared03.fact336 («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact8 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared02.fact294 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ fact8 («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact10 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact278 Shared03.fact322 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact11 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic100 _ _ _ fact10 Shared03.fact322 («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact12 : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared02.fact279 Shared03.fact323 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact13 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact12 Shared03.fact323 («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact14 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact276 Shared03.fact330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact15 : FirstCountableTopology (sp2) :=
  propLogic100 _ _ _ fact14 Shared03.fact330 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact16 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic1 _ _ Shared03.fact330 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact17 : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact100 fact16 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact18 : FrechetUrysohnSpace (sp2) :=
  propLogic100 _ _ _ fact17 fact16 («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact19 : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact102 Shared03.fact332 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact20 : SequentialSpace (sp2) :=
  propLogic100 _ _ _ fact19 Shared03.fact332 («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact21 : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact89 Shared03.fact324 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact22 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic100 _ _ _ fact21 Shared03.fact324 («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact23 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem fact24 : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact112 fact23 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact25 : TopologyByExample.RadialSpace (sp2) :=
  propLogic100 _ _ _ fact24 fact23 («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact26 : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact306 Shared03.fact333 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact27 : SeqCompactSpace (sp2) :=
  propLogic100 _ _ _ fact26 Shared03.fact333 («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact28 : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic120 _ _ _ Shared01.fact104 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic106 _ _ _ fact28 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact30 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic2 _ _ _ Shared03.fact335 Shared03.fact333 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)))
private theorem fact31 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic121 _ _ _ Shared02.fact291 fact30 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact32 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic103 _ _ _ fact31 fact30 («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact33 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic193 _ _ _ _ _ Shared03.fact68 Shared03.fact70 Shared03.fact73 Shared03.fact68 Shared03.fact70 Shared03.fact73 Shared03.fact89 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact284 fact33 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact35 : PerfectlyNormalSpace (sp2) :=
  propLogic100 _ _ _ fact34 fact33 («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact36 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic90 _ _ Shared03.fact69 Shared03.fact69 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact37 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem fact38 : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact277 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact39 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic100 _ _ _ fact38 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact40 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact41 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact80 fact40 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact42 : CompletelyNormalSpace (sp2) :=
  propLogic100 _ _ _ fact41 fact40 («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact43 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic194 _ _ _ Shared03.fact90 Shared03.fact89 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact88 fact43 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact45 : TopologyByExample.HereditarilySeparableSpace (sp2) :=
  propLogic100 _ _ _ fact44 fact43 («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared01.fact115 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic98 _ _ _ fact46 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact48 : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic89 _ _ _ Shared03.fact337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic98 _ _ _ fact48 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact50 : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared01.fact99 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ fact50 («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact52 : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared01.fact98 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact53 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic98 _ _ _ fact52 («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact54 : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact271 Shared03.fact320 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact55 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h114 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h115 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic195 _ _ _ Shared03.fact68 Shared03.fact100 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact56 : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared02.fact271 Shared03.fact320 fact55 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact57 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact54 Shared03.fact320 fact56 («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact58 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared01.fact93 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ fact58 («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact60 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared02.fact300 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact61 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact60 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared02.fact295 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact62 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact64 : ¬(PreconnectedSpace (sp2)) :=
  have h134 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h134
  have h135 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h135
  have h133 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h133
  have _h132 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := inferInstance
  have h137 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h137
  have h138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h138
  have _h136 : Nonempty (Circle × Circle) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact65 : CompactSpace (sp2) :=
  propLogic100 _ _ _ fact54 Shared03.fact320 («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact66 : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared02.fact281 Shared03.fact335 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact67 : T2Space (sp2) :=
  propLogic100 _ _ _ fact66 Shared03.fact335 («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact68 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ Shared00.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact69 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ Shared00.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact70 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared00.fact41 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact71 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic98 _ _ _ Shared00.fact40 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact45 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact68 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact74 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared00.fact53 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact75 : ¬(FirstCountableTopology (sp4)) :=
  propLogic98 _ _ _ Shared00.fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact76 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact62 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact77 : ¬(SequentialSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact61 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact78 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact54 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact79 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h170 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h169 : TopologyByExample.RadialSpace unitInterval := propLogic1 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact79 h170
    exact h169
private theorem fact81 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ Shared00.fact67 fact80 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact82 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem fact83 : CountablyCompactSpace unitInterval :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h176 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h173 : SeqCompactSpace unitInterval := propLogic22 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact79 fact83 h176
    exact h173
private theorem fact85 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ Shared00.fact64 fact84 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact86 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic106 _ _ _ Shared00.fact65 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h183 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h182 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact79 h183
    exact h182
private theorem fact88 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic13 _ _ fact87 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem fact89 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ Shared00.fact43 fact88 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact90 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact51 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact91 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact44 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact92 : CompletelyNormalSpace (sp4) :=
  propLogic100 _ _ _ Shared00.fact42 fact87 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact93 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact66 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact94 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact96 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic21 _ _ _ fact94 fact96 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ fact97 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact99 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem fact100 : T2Space unitInterval :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem fact101 : T1Space unitInterval :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
private theorem fact102 : T0Space unitInterval :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
private theorem fact103 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
private theorem fact104 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
private theorem fact105 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
private theorem fact106 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic30 _ _ _ fact102 fact105 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact108 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ Shared00.fact60 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact109 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact59 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h219 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h218 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic148 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared00.fact37 fact82 Shared00.fact38 fact79 h219
    exact h218
private theorem fact111 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact112 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact56 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact113 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact114 : ¬(PreconnectedSpace (sp4)) :=
  have _h227 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h228 : Nonempty unitInterval := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact115 : CompactSpace (sp4) :=
  propLogic100 _ _ _ Shared00.fact37 fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact116 : T2Space (sp4) :=
  propLogic100 _ _ _ Shared00.fact39 fact100 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact117 : ¬(Finite (sp7)) :=
  propLogic98 _ _ _ Shared01.fact97 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact118 : ¬(Countable (sp7)) :=
  propLogic98 _ _ _ Shared01.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact119 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact120 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic19 _ _ _ _ fact82 fact100 fact119 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)))
private theorem fact121 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared02.fact290 fact120 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact122 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
private theorem fact123 : SecondCountableTopology unitInterval :=
  propLogic38 _ _ _ fact83 fact122 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
private theorem fact124 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact125 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic100 _ _ _ Shared01.fact117 fact124 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic98 _ _ _ Shared02.fact294 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact127 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic100 _ _ _ Shared02.fact278 fact127 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact129 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic38 _ _ _ fact82 fact99 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact130 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (unitInterval)))
private theorem fact131 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ Shared02.fact279 fact130 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact132 : FirstCountableTopology (sp7) :=
  propLogic100 _ _ _ Shared02.fact276 fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact133 : FrechetUrysohnSpace unitInterval :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem fact134 : FrechetUrysohnSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact100 fact133 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact135 : SequentialSpace unitInterval :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)))
private theorem fact136 : SequentialSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact102 fact135 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact137 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem fact138 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)))
private theorem fact139 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact89 fact138 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact140 : TopologyByExample.RadialSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact112 fact80 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact141 : SeqCompactSpace (sp7) :=
  propLogic100 _ _ _ Shared02.fact306 fact84 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact142 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic106 _ _ _ Shared01.fact104 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact143 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic103 _ _ _ Shared02.fact291 fact88 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact144 : PerfectlyNormalSpace unitInterval :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact145 : PerfectlyNormalSpace (sp7) :=
  propLogic100 _ _ _ Shared02.fact284 fact144 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact146 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact147 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic100 _ _ _ Shared02.fact277 fact146 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact148 : CompletelyNormalSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact80 fact87 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact149 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact88 fact137 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact115 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic96 _ _ _ fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact152 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic98 _ _ _ Shared01.fact99 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact153 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact98 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h309 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h308 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic148 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact271 fact82 Shared02.fact275 fact79 h309
    exact h308
private theorem fact155 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact93 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact156 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic98 _ _ _ Shared02.fact300 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact157 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic98 _ _ _ Shared02.fact295 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact158 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic98 _ _ _ Shared02.fact312 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(PreconnectedSpace (sp7)) := by
  have h319 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (PreconnectedSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : PreconnectedSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp7))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp7))
  have h316 : ¬(PreconnectedSpace (sp7)) := propLogic61 (PreconnectedSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (LocallyConnectedSpace (sp7)) fact154 fact158 h319
  exact h316
private theorem fact160 : CompactSpace (sp7) :=
  propLogic100 _ _ _ Shared02.fact271 fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact161 : T2Space (sp7) :=
  propLogic100 _ _ _ Shared02.fact281 fact100 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact162 : ¬(Finite (sp3)) :=
  have _h325 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h327 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h327
  have h328 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h328
  have _h326 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact308 («conditional_rule.product-finite» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact163 : ¬(Countable (sp3)) :=
  have _h331 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h333 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h333
  have h334 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h334
  have _h332 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact297 («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact164 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic57 _ _ _ Shared03.fact283 Shared03.fact319 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact165 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic57 _ _ _ Shared03.fact318 Shared03.fact336 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h341 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h343 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h343
  have h344 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h344
  have _h342 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact313 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact167 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have h348 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h348
  have h349 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h349
  have _h347 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact296 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact168 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h353 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h353
  have h354 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h354
  have _h352 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact295 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact169 : ¬(FirstCountableTopology (sp3)) :=
  have h358 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h358
  have h359 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h359
  have _h357 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact290 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact170 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact284 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact171 : FrechetUrysohnSpace (sp3) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact172 : SequentialSpace (sp3) :=
  propLogic196 _ _ _ _ _ _ _ _ _ Shared03.fact299 Shared03.fact320 Shared03.fact335 Shared03.fact330 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact173 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic63 _ _ _ _ _ _ _ Shared03.fact285 Shared03.fact287 Shared03.fact300 Shared03.fact324 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact174 : TopologyByExample.RadialSpace (sp3) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact175 : SeqCompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact317 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact176 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h374 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h376 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h376
  have h377 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h377
  have _h375 : Nonempty (Circle × Circle) := inferInstance
  propLogic120 _ _ _ Shared03.fact311 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact177 : T2Space (sp3) :=
  propLogic57 _ _ _ Shared03.fact287 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact178 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact177 fact175 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact179 : ¬(PerfectlyNormalSpace (sp3)) :=
  have h385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h385
  have h386 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h386
  have _h384 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact315 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ Shared03.fact315 Shared03.fact334 Shared03.fact330 Shared03.fact325 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic8 _ _ _ fact177 fact180 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact182 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h393 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h395 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h395
  have h396 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h396
  have _h394 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ Shared03.fact312 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact183 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h399 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h401 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h401
  have h402 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h402
  have _h400 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact302 («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact184 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h405 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have h408 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h408
  have _h406 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared03.fact337 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact185 : ¬(ExtremallyDisconnected (sp3)) :=
  have h412 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h412
  have h413 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h413
  have _h411 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact307 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact186 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h416 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h418 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h418
  have h419 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h419
  have _h417 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ Shared03.fact309 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h422 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h424 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h424
  have h425 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h425
  have _h423 : Nonempty (Circle × Circle) := inferInstance
  propLogic167 _ _ _ _ _ Shared03.fact285 Shared03.fact314 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact188 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h428 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h430 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h430
  have h431 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h431
  have _h429 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact304 («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact189 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h434 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h436 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h436
  have h437 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h437
  have _h435 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact305 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact190 : ¬(PreconnectedSpace (sp3)) :=
  have _h440 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h442 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h442
  have h443 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h443
  have _h441 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact293 («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact191 : CompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact285 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact192 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact193 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact194 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact195 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic98 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact196 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact197 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact253 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact198 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact240 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact199 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact200 : FrechetUrysohnSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact245 Shared03.fact298 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact201 : SequentialSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact246 Shared03.fact299 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact202 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact247 Shared03.fact300 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact203 : TopologyByExample.RadialSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact252 Shared03.fact316 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact204 : SeqCompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact233 Shared03.fact317 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact205 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic106 _ _ _ Shared00.fact124 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact206 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic103 _ _ _ Shared01.fact339 Shared03.fact294 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact207 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact215 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact208 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact267 Shared03.fact286 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact209 : CompletelyNormalSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact338 Shared03.fact288 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact254 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact302 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ZeroDimensionalSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact269 Shared03.fact289 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact213 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ Shared00.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact125 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact215 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact204 Shared03.fact285 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact216 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact217 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact305 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact218 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact203 Shared03.fact284 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : ¬(PreconnectedSpace (sp1)) :=
  have _h502 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h503 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : CompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact204 Shared03.fact285 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : T2Space (sp1) :=
  propLogic100 _ _ _ Shared03.fact205 Shared03.fact287 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact222 : ¬(Finite (sp5)) :=
  have _h510 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h512
  have h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h513
  have _h511 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact223 : ¬(Countable (sp5)) :=
  have _h516 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h518 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h518
  have h519 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h519
  have _h517 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact224 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h522 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h524 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h524
  have h525 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h525
  have _h523 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact207 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact225 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h528 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h530 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h530
  have h531 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h531
  have _h529 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared03.fact206 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h534 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h536 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h536
  have h537 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h537
  have _h535 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared00.fact129 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact227 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have h541 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h541
  have h542 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h542
  have _h540 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact253 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact228 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h546 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h546
  have h547 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h547
  have _h545 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact240 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact229 : ¬(FirstCountableTopology (sp5)) :=
  have h551 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h551
  have h552 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h552
  have _h550 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact214 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact230 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic57 _ _ _ Shared03.fact203 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact231 : FrechetUrysohnSpace (sp5) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact232 : SequentialSpace (sp5) :=
  propLogic196 _ _ _ _ _ _ _ _ _ Shared03.fact246 Shared03.fact320 Shared03.fact335 Shared03.fact330 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact233 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic63 _ _ _ _ _ _ _ Shared03.fact204 Shared03.fact205 Shared03.fact247 Shared03.fact324 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact234 : TopologyByExample.RadialSpace (sp5) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact235 : SeqCompactSpace (sp5) :=
  propLogic57 _ _ _ Shared03.fact233 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact236 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h567 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h569 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h569
  have h570 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h570
  have _h568 : Nonempty (Circle × Circle) := inferInstance
  propLogic120 _ _ _ Shared00.fact124 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact237 : T2Space (sp5) :=
  propLogic57 _ _ _ Shared03.fact205 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact238 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic2 _ _ _ fact237 fact235 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact239 : ¬(PerfectlyNormalSpace (sp5)) :=
  have h578 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h578
  have h579 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h579
  have _h577 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared03.fact215 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact240 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ Shared03.fact215 Shared03.fact334 Shared03.fact330 Shared03.fact325 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact241 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic8 _ _ _ fact237 fact240 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact242 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h586 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h588 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h588
  have h589 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h589
  have _h587 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ Shared03.fact254 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h593 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h594 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic95 _ _ Shared03.fact103 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h596 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h598 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h598
  have h599 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h599
  have _h597 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ fact243 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h602 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h604 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h604
  have h605 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h605
  have _h603 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared03.fact337 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact246 : ¬(ExtremallyDisconnected (sp5)) :=
  have h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h609
  have h610 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h610
  have _h608 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ Shared00.fact123 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h613 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h615 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h615
  have h616 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h616
  have _h614 : Nonempty (Circle × Circle) := inferInstance
  propLogic161 _ _ _ Shared00.fact125 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h619 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h621 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h621
  have h622 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h622
  have _h620 : Nonempty (Circle × Circle) := inferInstance
  propLogic167 _ _ _ _ _ Shared03.fact204 Shared03.fact256 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h625 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h627 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h627
  have h628 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h628
  have _h626 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared00.fact120 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic57 _ _ _ Shared03.fact202 Shared03.fact327 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(PreconnectedSpace (sp5)) :=
  have _h633 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h635 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h635
  have h636 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h636
  have _h634 : Nonempty (Circle × Circle) := inferInstance
  propLogic67 _ _ _ Shared00.fact109 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : CompactSpace (sp5) :=
  propLogic57 _ _ _ Shared03.fact204 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(Finite (sp6)) :=
  propLogic67 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(Countable (sp6)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic67 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic67 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact253 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared03.fact240 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(FirstCountableTopology (sp6)) :=
  propLogic67 _ _ _ Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : FrechetUrysohnSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact245 fact16 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : SequentialSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact246 Shared03.fact332 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact247 Shared03.fact324 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : TopologyByExample.RadialSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact252 fact23 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact265 : SeqCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact233 Shared03.fact333 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact266 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic120 _ _ _ Shared00.fact124 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic121 _ _ _ Shared01.fact339 fact30 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact268 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact215 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact269 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact267 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact270 : CompletelyNormalSpace (sp6) :=
  propLogic119 _ _ _ Shared01.fact338 fact40 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact254 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic89 _ _ _ fact243 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic89 _ _ _ Shared03.fact337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic67 _ _ _ Shared00.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic67 _ _ _ Shared00.fact125 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact276 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact204 Shared03.fact320 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic67 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact278 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact202 Shared03.fact327 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact203 Shared03.fact321 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact280 : ¬(PreconnectedSpace (sp6)) :=
  have _h695 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h697 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h697
  have h698 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h698
  have _h696 : Nonempty (Circle × Circle) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact281 : CompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact204 Shared03.fact320 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact282 : T2Space (sp6) :=
  propLogic119 _ _ _ Shared03.fact205 Shared03.fact335 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact283 : ¬(Finite (Circle × Circle)) :=
  have _h706 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h707 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic95 _ _ Shared03.fact81 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact284 : ¬(Finite (sp8)) :=
  propLogic181 _ _ fact283 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact285 : ¬(Countable (Circle × Circle)) :=
  have _h712 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h713 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic95 _ _ Shared03.fact84 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact286 : ¬(Countable (sp8)) :=
  propLogic181 _ _ fact285 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact287 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic197 _ _ Shared03.fact319 Shared03.fact319 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact288 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic197 _ _ Shared03.fact336 Shared03.fact336 («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact289 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic197 _ _ fact36 fact36 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact290 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic197 _ _ Shared03.fact322 Shared03.fact322 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact291 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic197 _ _ Shared03.fact323 Shared03.fact323 («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact292 : FirstCountableTopology (sp8) :=
  propLogic197 _ _ Shared03.fact330 Shared03.fact330 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact293 : FrechetUrysohnSpace (sp8) :=
  propLogic197 _ _ fact16 fact16 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact294 : SequentialSpace (sp8) :=
  propLogic197 _ _ Shared03.fact332 Shared03.fact332 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact295 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic197 _ _ Shared03.fact324 Shared03.fact324 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact296 : TopologyByExample.RadialSpace (sp8) :=
  propLogic197 _ _ fact23 fact23 («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact297 : SeqCompactSpace (sp8) :=
  propLogic197 _ _ Shared03.fact333 Shared03.fact333 («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact298 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic183 _ _ Shared03.fact331 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact299 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic198 _ _ fact30 fact30 («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact300 : PerfectlyNormalSpace (sp8) :=
  propLogic197 _ _ fact33 fact33 («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact301 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic197 _ _ fact37 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact302 : CompletelyNormalSpace (sp8) :=
  propLogic197 _ _ fact40 fact40 («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact303 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic197 _ _ fact43 fact43 («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact304 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic181 _ _ fact243 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic181 _ _ Shared03.fact337 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact306 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic181 _ _ Shared03.fact328 («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact307 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic181 _ _ Shared03.fact329 («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact308 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic199 _ _ _ Shared03.fact320 Shared03.fact320 fact55 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact309 : TopologyByExample.DyadicSpace (sp8) :=
  propLogic197 _ _ Shared03.fact326 Shared03.fact326 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact310 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic197 _ _ Shared03.fact327 Shared03.fact327 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact311 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic197 _ _ Shared03.fact321 Shared03.fact321 («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact312 : ¬(PreconnectedSpace (sp8)) :=
  have h768 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h768
  have h769 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h769
  have _h767 : Nonempty (Circle × Circle) := inferInstance
  have h771 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h771
  have h772 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h772
  have _h770 : Nonempty (Circle × Circle) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact313 : CompactSpace (sp8) :=
  propLogic197 _ _ Shared03.fact320 Shared03.fact320 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact314 : T2Space (sp8) :=
  propLogic197 _ _ Shared03.fact335 Shared03.fact335 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact315 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact316 : ¬(Finite (sp9)) :=
  propLogic95 _ _ fact315 («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact317 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
private theorem fact318 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem fact319 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact320 : ¬(Countable unitInterval) :=
  propLogic5 _ _ _ fact317 fact319 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
private theorem fact321 : ¬(Countable (sp9)) :=
  propLogic95 _ _ fact320 («conditional_rule.sum-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact322 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic200 _ _ fact120 fact120 («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact323 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic200 _ _ fact124 fact124 («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact324 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic200 _ _ fact99 fact99 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact325 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic200 _ _ fact127 fact127 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact326 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic200 _ _ fact130 fact130 («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact327 : FirstCountableTopology (sp9) :=
  propLogic200 _ _ fact119 fact119 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact328 : FrechetUrysohnSpace (sp9) :=
  propLogic200 _ _ fact133 fact133 («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact329 : SequentialSpace (sp9) :=
  propLogic200 _ _ fact135 fact135 («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact330 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic200 _ _ fact138 fact138 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact331 : TopologyByExample.RadialSpace (sp9) :=
  propLogic200 _ _ fact80 fact80 («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact332 : SeqCompactSpace (sp9) :=
  propLogic200 _ _ fact84 fact84 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact333 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic84 _ _ _ fact129 fact315 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem fact334 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic93 _ _ fact333 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact335 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic201 _ _ fact88 fact88 («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact336 : PerfectlyNormalSpace (sp9) :=
  propLogic200 _ _ fact144 fact144 («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact337 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic200 _ _ fact146 fact146 («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact338 : CompletelyNormalSpace (sp9) :=
  propLogic200 _ _ fact87 fact87 («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact339 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic200 _ _ fact137 fact137 («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact340 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic95 _ _ fact97 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic95 _ _ fact106 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact342 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic14 _ _ _ fact100 fact105 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (unitInterval)))
private theorem fact343 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic95 _ _ fact342 («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact344 : RegularSpace unitInterval :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact345 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact346 : CompletelyRegularSpace unitInterval :=
  propLogic20 _ _ _ fact344 fact345 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
private theorem fact347 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic28 _ _ _ _ fact346 fact100 fact333 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)))
private theorem fact348 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic95 _ _ fact347 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h841 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h840 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic202 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) fact82 fact82 fact79 fact79 h841
    exact h840
private theorem fact350 : TopologyByExample.DyadicSpace (sp9) :=
  propLogic200 _ _ fact129 fact129 («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact351 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic38 _ _ _ fact82 fact99 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem fact352 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic200 _ _ fact351 fact351 («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact353 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem fact354 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic200 _ _ fact353 fact353 («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact355 : ¬(PreconnectedSpace (sp9)) :=
  have _h853 : Nonempty unitInterval := inferInstance
  have _h854 : Nonempty unitInterval := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact356 : CompactSpace (sp9) :=
  propLogic200 _ _ fact82 fact82 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact357 : T2Space (sp9) :=
  propLogic200 _ _ fact100 fact100 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact358 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem fact359 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact360 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact361 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem fact362 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic39 _ _ fact361 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact363 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact362 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact364 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact365 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic39 _ _ fact361 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact366 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact367 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact368 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem fact369 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact368 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact370 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact371 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact372 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic20 _ _ _ fact369 fact371 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact373 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact372 fact358 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact374 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact375 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic29 _ _ _ _ fact370 fact369 fact362 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact376 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic82 _ _ _ _ _ fact370 fact369 fact374 fact362 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact377 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic52 _ _ fact361 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact378 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact379 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic82 _ _ _ _ _ fact370 fact369 fact374 fact362 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact380 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic70 _ _ _ fact361 fact369 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact381 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic84 _ _ _ fact368 fact360 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact382 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact369 fact365 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact383 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact384 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic15 _ _ _ _ fact370 fact369 fact380 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact385 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem fact386 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact387 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic11 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact388 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact389 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic24 _ _ _ fact369 fact388 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact390 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact385 fact389 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact391 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic38 _ _ _ fact370 fact369 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact392 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact393 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic28 _ _ _ _ fact392 fact369 fact381 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h925 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h924 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) fact365 h925
  exact h924
private theorem fact395 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact374 fact367 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact396 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact397 : ¬(SecondCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared00.fact107 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact398 : ¬(SecondCountableTopology (sp0)) :=
  propLogic79 _ _ fact397 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp1)))
private theorem fact399 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact398 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact400 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic69 _ _ fact197 («conditional_rule.uniform-cone-separable» (X := (sp1)))
private theorem fact401 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact402 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic69 _ _ fact194 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp1)))
private theorem fact403 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic69 _ _ fact195 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp1)))
private theorem fact404 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic79 _ _ fact196 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp1)))
private theorem fact405 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic69 _ _ fact198 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp1)))
private theorem fact406 : ¬(FirstCountableTopology (sp0)) :=
  propLogic69 _ _ fact199 («conditional_rule.uniform-cone-first-countable» (X := (sp1)))
private theorem fact407 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic58 _ _ fact218 («conditional_rule.uniform-cone-corson-compact» (X := (sp1)))
private theorem fact408 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact409 : SequentialSpace (sp0) :=
  propLogic58 _ _ fact201 («conditional_rule.uniform-cone-sequential» (X := (sp1)))
private theorem fact410 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic80 _ _ _ _ fact220 fact221 fact202 («conditional_rule.uniform-cone-countable-tightness» (X := (sp1)))
private theorem fact411 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact412 : SeqCompactSpace (sp0) :=
  propLogic58 _ _ fact204 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp1)))
private theorem fact413 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have h964 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h964
  have _h963 : Nonempty (sp1) := inferInstance
  propLogic41 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp1)))
private theorem fact414 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic69 _ _ fact206 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp1)))
private theorem fact415 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic69 _ _ fact207 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp1)))
private theorem fact416 : T2Space (sp0) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp1)))
private theorem fact417 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic43 _ _ fact207 («conditional_rule.uniform-cone-not-completely-normal» (X := (sp1)))
private theorem fact418 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact416 fact417 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact419 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic69 _ _ fact210 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp1)))
private theorem fact420 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h980 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h980
  have _h979 : Nonempty (sp1) := inferInstance
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp1)))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h984 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h984
  have _h983 : Nonempty (sp1) := inferInstance
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp1)))
private theorem fact422 : ¬(TopologyByExample.FSpace (sp0)) :=
  have h989 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h989
  have _h988 : Nonempty (sp1) := inferInstance
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp1)))
private theorem fact423 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic4 _ _ fact422 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact424 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic79 _ _ fact192 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp1)))
private theorem fact425 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic79 _ _ fact216 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp1)))
private theorem fact426 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic69 _ _ fact217 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp1)))
private theorem fact427 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic41 _ («conditional_rule.uniform-cone-path-connected» (X := (sp1)))
private theorem fact428 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact429 : CompactSpace (sp0) :=
  have h1004 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h1004
  have _h1003 : Nonempty (sp1) := inferInstance
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp1)))
private theorem fact430 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem fact431 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
-- 0011011111111101111000000000: sum(sum(double-arrow, torus), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(Finite (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(Countable (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SequentialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), @OrderTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) := ⟨fact1, fact3, fact5, fact7, fact9, fact11, fact13, fact15, fact18, fact20, fact22, fact25, fact27, fact29, fact32, fact35, fact39, fact42, fact45, fact47, fact49, fact51, fact53, fact57, fact59, fact61, fact63, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) = (fun i ↦ (507884 : Nat).testBit i.val) :=
  Core.mk_realises 507884 (dec_false fact1) (dec_false fact3) (dec_true fact5) (dec_true fact7) (dec_false fact9) (dec_true fact11) (dec_true fact13) (dec_true fact15) (dec_true fact18) (dec_true fact20) (dec_true fact22) (dec_true fact25) (dec_true fact27) (dec_true fact29) (dec_false fact32) (dec_true fact35) (dec_true fact39) (dec_true fact42) (dec_true fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (507884 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), inferInstance, ⟨fact65, fact67⟩, realises28⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact81, fact85, fact86, fact89, fact90, fact91, fact92, fact93, fact98, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact81) (dec_true fact85) (dec_true fact86) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92) (dec_false fact93) (dec_false fact98) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact115, fact116⟩, realises81⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact117, fact118, fact121, fact125, fact126, fact128, fact131, fact132, fact134, fact136, fact139, fact140, fact141, fact142, fact143, fact145, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact117) (dec_false fact118) (dec_true fact121) (dec_true fact125) (dec_false fact126) (dec_true fact128) (dec_true fact131) (dec_true fact132) (dec_true fact134) (dec_true fact136) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_true fact145) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact160, fact161⟩, realises85⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact173, fact174, fact175, fact176, fact178, fact179, fact181, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact170, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact170) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact191, fact177⟩, realises98⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact220, fact221⟩, realises106⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact231, fact232, fact233, fact234, fact235, fact236, fact238, fact239, fact241, fact240, fact242, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact230, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact230) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact252, fact237⟩, realises109⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact281, fact282⟩, realises112⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact284, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact284) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact313, fact314⟩, realises125⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨fact316, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact343, fact348, fact349, fact350, fact352, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false fact316) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_true fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_true fact352) (dec_true fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact356, fact357⟩, realises126⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact360, fact364, fact362, fact358, fact367, fact373, fact374, fact375, fact376, fact378, fact377, fact379, fact380, fact381, fact361, fact366, fact382, fact365, fact383, fact384, fact387, fact390, fact393, fact394, fact368, fact395, fact396, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact360) (dec_false fact364) (dec_false fact362) (dec_false fact358) (dec_false fact367) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_true fact361) (dec_false fact366) (dec_false fact382) (dec_false fact365) (dec_false fact383) (dec_false fact384) (dec_false fact387) (dec_false fact390) (dec_false fact393) (dec_false fact394) (dec_true fact368) (dec_false fact395) (dec_false fact396) (dec_true fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact370, fact369⟩, realises165⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact399, fact401, fact402, fact403, fact404, fact400, fact405, fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact418, fact417, fact419, fact420, fact421, fact423, fact422, fact424, fact425, fact426, fact407, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false fact399) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact400) (dec_false fact405) (dec_false fact406) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact418) (dec_false fact417) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact423) (dec_false fact422) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact407) (dec_true fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨fact429, fact416⟩, realises167⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact315, fact320, fact120, fact124, fact99, fact127, fact130, fact119, fact133, fact135, fact138, fact80, fact84, fact333, fact88, fact144, fact146, fact87, fact137, fact97, fact106, fact342, fact347, fact79, fact129, fact351, fact353, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact315) (dec_false fact320) (dec_true fact120) (dec_true fact124) (dec_true fact99) (dec_true fact127) (dec_true fact130) (dec_true fact119) (dec_true fact133) (dec_true fact135) (dec_true fact138) (dec_true fact80) (dec_true fact84) (dec_true fact333) (dec_false fact88) (dec_true fact144) (dec_true fact146) (dec_true fact87) (dec_true fact137) (dec_false fact97) (dec_false fact106) (dec_false fact342) (dec_false fact347) (dec_true fact79) (dec_true fact129) (dec_true fact351) (dec_true fact353) (dec_true fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact82, fact100⟩, realises177⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
