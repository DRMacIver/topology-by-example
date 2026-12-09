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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.LongOrderArcs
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
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp2 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp3 := (ℕ → Bool) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp5 := (Circle) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp6 := (Circle) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp7 := OnePoint TopologyByExample.LongRay
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact3 : ¬(Finite (sp1)) :=
  propLogic96 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
private theorem fact5 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact6 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact6 fact0 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact8 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic96 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact9 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact10 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact11 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact12 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic96 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact14 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic96 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact18 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact19 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact20 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ fact19 Shared00.fact145 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact21 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact22 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact23 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic7 _ _ _ _ fact21 fact22 fact11 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact24 : ¬(FirstCountableTopology (sp1)) :=
  propLogic96 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic66 _ _ _ _ _ fact21 fact22 fact19 fact11 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic96 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact27 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact28 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact29 : ¬(SequentialSpace (sp1)) :=
  propLogic96 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic96 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic66 _ _ _ _ _ fact21 fact22 fact19 fact11 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact32 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic96 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact33 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact10 fact22 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact34 : ¬(SeqCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact35 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic48 _ _ _ fact18 fact2 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact36 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic117 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic117 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact38 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic96 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact39 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 _ _ _ fact22 fact14 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact40 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic96 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact41 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic96 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact43 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic96 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact44 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ _ _ fact21 fact22 fact33 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact45 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact47 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic26 _ _ _ _ fact5 fact22 fact35 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact48 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact49 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic96 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact50 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic96 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h97 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h96 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) fact14 h97
  exact h96
private theorem fact52 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ fact21 Shared00.fact134 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact53 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact152 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact54 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact19 fact16 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact57 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact58 : ¬(PreconnectedSpace (sp1)) :=
  have _h110 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have _h111 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact59 : CompactSpace (sp1) :=
  propLogic98 _ _ _ fact21 Shared00.fact134 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact60 : T2Space (sp1) :=
  propLogic98 _ _ _ fact22 Shared00.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact61 : ¬(Finite (sp2)) :=
  propLogic92 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic92 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact64 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact65 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic92 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic92 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact67 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic113 _ _ _ fact19 Shared00.fact237 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(FirstCountableTopology (sp2)) :=
  propLogic92 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact69 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic92 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(SequentialSpace (sp2)) :=
  propLogic92 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact71 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic92 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact72 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic92 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact73 : ¬(SeqCompactSpace (sp2)) :=
  propLogic92 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact74 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic114 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact75 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic114 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact76 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic92 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact77 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic92 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact78 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic92 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact79 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic92 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic92 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact272 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact82 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic92 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact83 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic92 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact84 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ fact21 Shared00.fact228 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact85 : TopologyByExample.DyadicSpace (sp2) :=
  propLogic113 _ _ _ fact18 Shared00.fact245 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact86 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic92 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact87 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic92 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact88 : ¬(PreconnectedSpace (sp2)) :=
  have _h172 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have h174 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h174
  have h175 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h175
  have _h173 : Nonempty (Circle × Circle) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact89 : CompactSpace (sp2) :=
  propLogic113 _ _ _ fact21 Shared00.fact228 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact90 : T2Space (sp2) :=
  propLogic113 _ _ _ fact22 Shared00.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact91 : ¬(Finite (sp0)) :=
  propLogic96 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact92 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic96 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact93 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact94 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact95 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic96 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic96 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact97 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ fact19 Shared02.fact184 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact98 : ¬(FirstCountableTopology (sp0)) :=
  propLogic96 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact99 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic96 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact100 : ¬(SequentialSpace (sp0)) :=
  propLogic96 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact101 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic96 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact102 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic96 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact103 : ¬(SeqCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact104 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic117 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact105 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic117 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact106 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic96 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact107 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic96 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact108 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic96 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact109 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic96 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact110 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact111 : ZeroDimensionalSpace (sp0) :=
  propLogic98 _ _ _ fact4 Shared02.fact215 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact112 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic96 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact113 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic96 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact114 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ fact21 Shared02.fact175 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact115 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact190 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact117 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact118 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact119 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact120 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic130 _ _ _ fact4 fact119 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact121 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact122 : TotallyDisconnectedSpace (sp0) :=
  propLogic98 _ _ _ fact121 Shared02.fact205 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact123 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact19 fact1 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact124 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact125 : ¬(DiscreteTopology (sp0)) :=
  propLogic96 _ _ _ fact124 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact126 : ¬(PreconnectedSpace (sp0)) :=
  propLogic19 _ _ _ fact122 fact125 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact127 : CompactSpace (sp0) :=
  propLogic98 _ _ _ fact21 Shared02.fact175 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact128 : T2Space (sp0) :=
  propLogic98 _ _ _ fact22 Shared02.fact193 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact129 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic4 _ _ fact11 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact130 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact131 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact132 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic19 _ _ _ fact4 fact131 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact133 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact134 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact135 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact136 : ¬(SecondCountableTopology (sp7)) :=
  propLogic70 _ _ fact135 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact137 : ¬(SecondCountableTopology (sp3)) :=
  have _h273 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact136 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact138 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact139 : ¬(Countable (sp3)) :=
  have _h277 : Nonempty (ℕ → Bool) := inferInstance
  have _h278 : Nonempty (sp7) := inferInstance
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact140 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
private theorem fact141 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic6 _ _ fact140 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem fact142 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic68 _ _ fact141 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)))
private theorem fact143 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic55 _ _ _ Shared03.fact42 fact142 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact144 : CompactSpace (sp7) :=
  propLogic57 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
private theorem fact145 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h292 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h291 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact145 h292
    exact h291
private theorem fact147 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact148 : T2Space (sp7) :=
  propLogic72 _ _ _ fact146 fact147 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact149 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic31 _ _ _ _ fact144 fact148 fact142 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp7)) (h3 := h3))
private theorem fact150 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic55 _ _ _ Shared03.fact97 fact149 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact151 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact152 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic70 _ _ fact151 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact153 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)))
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h301 : Nonempty (ℕ → Bool) := inferInstance
  have _h302 : Nonempty (sp7) := inferInstance
  propLogic87 _ _ _ fact153 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact155 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic69 _ _ fact134 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact156 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h307 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact155 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact157 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic69 _ _ fact133 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact158 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h312 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact157 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact159 : T1Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact160 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact161 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact162 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact163 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic24 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact164 : ¬(FirstCountableTopology (sp7)) :=
  propLogic71 _ _ _ fact159 fact163 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact165 : ¬(FirstCountableTopology (sp3)) :=
  have _h323 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact164 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact166 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := by
  have h328 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp7)) → (FirstCountableTopology (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp7))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp7))
  have h327 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := propLogic38 (TopologyByExample.CountablyTightSpace (sp7)) (FirstCountableTopology (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact166 fact164 h328
  exact h327
private theorem fact168 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic158 _ _ _ _ _ _ _ Shared03.fact91 fact167 Shared03.fact80 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact169 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact170 : ¬(SequentialSpace (sp7)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
private theorem fact171 : ¬(SequentialSpace (sp3)) :=
  have _h332 : Nonempty (ℕ → Bool) := inferInstance
  have _h333 : Nonempty (sp7) := inferInstance
  propLogic90 _ _ _ fact170 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact172 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h336 : Nonempty (ℕ → Bool) := inferInstance
  have _h337 : Nonempty (sp7) := inferInstance
  propLogic90 _ _ _ fact167 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact173 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact174 : SeqCompactSpace (sp7) :=
  propLogic86 _ _ fact173 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
private theorem fact175 : SeqCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact76 fact174 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact176 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h344 : Nonempty (ℕ → Bool) := inferInstance
  have _h345 : Nonempty (sp7) := inferInstance
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact177 : T2Space (sp3) :=
  propLogic55 _ _ _ Shared03.fact73 fact148 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact178 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic28 _ _ _ fact177 fact175 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact179 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h352 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact152 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact180 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic24 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact181 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic70 _ _ fact180 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)))
private theorem fact182 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h359 : Nonempty (ℕ → Bool) := inferInstance
  have _h360 : Nonempty (sp7) := inferInstance
  propLogic90 _ _ _ fact181 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact183 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic88 _ _ _ _ _ _ _ _ _ fact152 Shared03.fact91 Shared03.fact83 Shared03.fact68 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact184 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact185 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic69 _ _ fact184 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)))
private theorem fact186 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h369 : Nonempty (ℕ → Bool) := inferInstance
  have _h370 : Nonempty (sp7) := inferInstance
  propLogic90 _ _ _ fact185 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h373 : Nonempty (ℕ → Bool) := inferInstance
  have _h374 : Nonempty (sp7) := inferInstance
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact188 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact189 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact190 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact191 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic70 _ _ fact191 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h385 : Nonempty (ℕ → Bool) := inferInstance
  have _h386 : Nonempty (sp7) := inferInstance
  propLogic87 _ _ _ fact192 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact194 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h389 : Nonempty (sp7) := inferInstance
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact195 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h392 : Nonempty (ℕ → Bool) := inferInstance
  have _h393 : Nonempty (sp7) := inferInstance
  propLogic159 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h396 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h395 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact183 h396
  exact h395
private theorem fact197 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact198 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h400 : Nonempty (ℕ → Bool) := inferInstance
  have _h401 : Nonempty (sp7) := inferInstance
  propLogic87 _ _ _ fact197 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact199 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7)))
private theorem fact200 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic5 _ _ fact199 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)))
private theorem fact201 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact202 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h410 : Nonempty (ℕ → Bool) := inferInstance
  have _h411 : Nonempty (sp7) := inferInstance
  propLogic87 _ _ _ fact201 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact203 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h414 : Nonempty (ℕ → Bool) := inferInstance
  have _h415 : Nonempty (sp7) := inferInstance
  propLogic87 _ _ _ fact200 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact204 : ¬(PreconnectedSpace (sp3)) :=
  have _h418 : Nonempty (ℕ → Bool) := inferInstance
  have _h419 : Nonempty (sp7) := inferInstance
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact205 : CompactSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact45 fact144 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact206 : ¬(SecondCountableTopology (sp5)) :=
  have _h425 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ fact136 («conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact207 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact206 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact208 : ¬(Countable (sp5)) :=
  have _h429 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h430 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ Shared01.fact54 («conditional_rule.product-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact209 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared01.fact43 fact142 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact210 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic18 _ _ _ Shared01.fact80 fact149 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h437 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h438 : Nonempty (sp7) := inferInstance
  propLogic94 _ _ _ fact153 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h441 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ fact155 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact213 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ fact157 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact214 : ¬(FirstCountableTopology (sp5)) :=
  have _h447 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ fact164 («conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact215 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic160 _ _ _ _ _ _ _ Shared01.fact79 fact167 Shared01.fact68 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact216 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact217 : ¬(SequentialSpace (sp5)) :=
  have _h454 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h455 : Nonempty (sp7) := inferInstance
  propLogic95 _ _ _ fact170 («conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact218 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h458 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h459 : Nonempty (sp7) := inferInstance
  propLogic95 _ _ _ fact167 («conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact219 : SeqCompactSpace (sp5) :=
  propLogic18 _ _ _ Shared01.fact78 fact174 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h464 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h465 : Nonempty (sp7) := inferInstance
  propLogic117 _ _ _ Shared01.fact68 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact221 : T2Space (sp5) :=
  propLogic18 _ _ _ Shared01.fact41 fact148 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact222 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic28 _ _ _ fact221 fact219 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact223 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h472 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ fact152 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact224 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h476 : Nonempty (sp7) := inferInstance
  propLogic95 _ _ _ fact181 («conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact225 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ fact152 Shared01.fact79 Shared01.fact42 Shared01.fact63 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h481 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h482 : Nonempty (sp7) := inferInstance
  propLogic95 _ _ _ fact185 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h485 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h486 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ Shared01.fact75 («conditional_rule.product-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h489 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h490 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ Shared01.fact81 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact229 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h493 : Nonempty (sp7) := inferInstance
  propLogic70 _ _ Shared01.fact67 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact230 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h496 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h497 : Nonempty (sp7) := inferInstance
  propLogic118 _ _ _ Shared01.fact69 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact231 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h500 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h501 : Nonempty (sp7) := inferInstance
  propLogic119 _ _ _ _ _ Shared01.fact39 Shared01.fact72 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact232 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h504 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h505 : Nonempty (sp7) := inferInstance
  propLogic94 _ _ _ fact197 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact233 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h508 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h509 : Nonempty (sp7) := inferInstance
  propLogic94 _ _ _ fact201 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact234 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h513 : Nonempty (sp7) := inferInstance
  propLogic94 _ _ _ fact200 («conditional_rule.product-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact235 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic3 _ _ Shared01.fact38 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact236 : PreconnectedSpace Circle :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
private theorem fact237 : PreconnectedSpace (sp7) :=
  propLogic161 _ _ _ fact162 fact189 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
private theorem fact238 : PreconnectedSpace (sp5) :=
  propLogic18 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact239 : CompactSpace (sp5) :=
  propLogic18 _ _ _ Shared01.fact39 fact144 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact240 : ¬(Finite (sp6)) :=
  propLogic96 _ _ _ Shared01.fact62 («conditional_rule.sum-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact241 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic94 _ _ _ fact155 («conditional_rule.sum-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact242 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact243 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared01.fact43 fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact244 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic98 _ _ _ Shared01.fact80 fact149 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact245 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic94 _ _ _ fact153 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact246 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ fact157 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (sp7)))
private theorem fact247 : ¬(FirstCountableTopology (sp6)) :=
  propLogic94 _ _ _ fact164 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact248 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic94 _ _ _ fact199 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (sp7)))
private theorem fact249 : ¬(SequentialSpace (sp6)) :=
  propLogic94 _ _ _ fact170 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (sp7)))
private theorem fact250 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic94 _ _ _ fact167 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : TopologyByExample.RadialSpace (sp7) := by
  first
  | infer_instance
  |
    have h549 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp7)) := by
      clear * - 
      let X : Type _ := sp7
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp7))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp7))
    have h548 : TopologyByExample.RadialSpace (sp7) := propLogic3 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (TopologyByExample.RadialSpace (sp7)) fact166 h549
    exact h548
private theorem fact252 : TopologyByExample.RadialSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact74 fact251 («conditional_rule.sum-radial» (X := (Circle)) (Y := (sp7)))
private theorem fact253 : SeqCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact78 fact174 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact254 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic117 _ _ _ Shared01.fact68 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h559 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h558 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic6 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact145 h559
    exact h558
private theorem fact256 : CompletelyNormalSpace (sp7) :=
  propLogic84 _ _ _ _ fact255 fact146 fact147 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
private theorem fact257 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic20 _ _ fact256 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp7)))
private theorem fact258 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic101 _ _ _ Shared01.fact49 fact257 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (sp7)))
private theorem fact259 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic94 _ _ _ fact152 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact260 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic94 _ _ _ fact181 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (sp7)))
private theorem fact261 : CompletelyNormalSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact45 fact256 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact262 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic94 _ _ _ fact185 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact263 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact75 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact81 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact265 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic96 _ _ _ Shared01.fact67 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (sp7)))
private theorem fact266 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact69 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (sp7)))
private theorem fact267 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared01.fact39 fact144 Shared01.fact72 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact268 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic94 _ _ _ fact197 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact269 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic94 _ _ _ fact201 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact270 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic94 _ _ _ fact200 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact271 : ¬(PreconnectedSpace (sp6)) :=
  have _h588 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h589 : Nonempty (sp7) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (sp7)))
private theorem fact272 : CompactSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact39 fact144 («conditional_rule.sum-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact273 : T2Space (sp6) :=
  propLogic98 _ _ _ Shared01.fact41 fact148 («conditional_rule.sum-t2» (X := (Circle)) (Y := (sp7)))
private theorem fact274 : ¬(Finite (sp4)) :=
  propLogic92 _ _ _ Shared03.fact77 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic87 _ _ _ fact155 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact276 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact277 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic113 _ _ _ Shared03.fact42 fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact278 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic113 _ _ _ Shared03.fact97 fact149 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact279 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic87 _ _ _ fact153 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact280 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ fact157 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact281 : ¬(FirstCountableTopology (sp4)) :=
  propLogic87 _ _ _ fact164 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact282 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic87 _ _ _ fact199 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact283 : ¬(SequentialSpace (sp4)) :=
  propLogic87 _ _ _ fact170 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact284 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic87 _ _ _ fact167 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact285 : TopologyByExample.RadialSpace (sp4) :=
  propLogic113 _ _ _ Shared03.fact87 fact251 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact286 : SeqCompactSpace (sp4) :=
  propLogic113 _ _ _ Shared03.fact76 fact174 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact287 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact288 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic115 _ _ _ Shared03.fact55 fact257 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact289 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic87 _ _ _ fact152 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact290 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic87 _ _ _ fact181 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact291 : CompletelyNormalSpace (sp4) :=
  propLogic113 _ _ _ Shared03.fact47 fact256 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact292 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic87 _ _ _ fact185 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic87 _ _ _ fact192 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact295 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic92 _ _ _ Shared03.fact79 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact296 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic92 _ _ _ Shared03.fact81 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h642 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp7
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h641 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic152 (CompactSpace (sp7)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact45 fact144 Shared03.fact46 fact166 h642
    exact h641
private theorem fact298 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic87 _ _ _ fact197 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact299 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic87 _ _ _ fact201 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact300 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic87 _ _ _ fact200 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact301 : ¬(PreconnectedSpace (sp4)) :=
  have _h650 : Nonempty (ℕ → Bool) := inferInstance
  have _h651 : Nonempty (sp7) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact302 : CompactSpace (sp4) :=
  propLogic113 _ _ _ Shared03.fact45 fact144 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact303 : T2Space (sp4) :=
  propLogic113 _ _ _ Shared03.fact73 fact148 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact304 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact305 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact306 : ¬(Countable (sp7)) :=
  propLogic69 _ _ fact305 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)))
private theorem fact307 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact308 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic25 _ _ _ fact160 fact307 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem fact309 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)))
private theorem fact310 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
private theorem fact311 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact312 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact311 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
private theorem fact313 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic69 _ _ fact313 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
private theorem fact315 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact316 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact189 fact315 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)))
private theorem fact317 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic70 _ _ fact316 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact318 : CompletelyRegularSpace (sp7) :=
  propLogic85 _ _ _ _ fact146 fact147 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
private theorem fact319 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic26 _ _ _ _ fact318 fact148 fact309 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
private theorem fact320 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared03.fact85 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
-- 0000001000000110000000000000: sum(cantor-cube-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact3, fact9, fact12, fact13, fact17, fact8, fact20, fact24, fact26, fact29, fact30, fact32, fact34, fact36, fact37, fact38, fact40, fact41, fact43, fact45, fact46, fact49, fact50, fact52, fact53, fact55, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24640 : Nat).testBit i.val) :=
  Core.mk_realises 24640 (dec_false fact3) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact17) (dec_false fact8) (dec_true fact20) (dec_false fact24) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_true fact36) (dec_true fact37) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_false fact55) (dec_false fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact59, fact60⟩, realises52⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact61, fact63, fact64, fact65, fact66, fact62, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact62) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact89, fact90⟩, realises54⟩
-- 0000001000000110000010000000: sum(cantor-cube-two-to-c, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact91, fact93, fact94, fact95, fact96, fact92, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  Core.mk_realises 1073216 (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact92) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact127, fact128⟩, realises56⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact2, fact130, fact11, fact0, fact16, fact7, fact19, fact23, fact25, fact28, fact27, fact31, fact33, fact35, fact10, fact15, fact39, fact14, fact42, fact44, fact4, fact48, fact47, fact51, fact18, fact54, fact56, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact2) (dec_false fact130) (dec_false fact11) (dec_false fact0) (dec_false fact16) (dec_false fact7) (dec_true fact19) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact27) (dec_false fact31) (dec_false fact33) (dec_true fact35) (dec_true fact10) (dec_false fact15) (dec_false fact39) (dec_false fact14) (dec_false fact42) (dec_false fact44) (dec_true fact4) (dec_false fact48) (dec_false fact47) (dec_false fact51) (dec_true fact18) (dec_false fact54) (dec_false fact56) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact21, fact22⟩, realises57⟩
-- 0011000000001100000000000000: product(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) := ⟨fact138, fact139, fact143, fact150, fact154, fact156, fact158, fact165, fact169, fact171, fact172, fact168, fact175, fact176, fact178, fact179, fact182, fact183, fact186, fact187, fact193, fact194, fact195, fact196, fact198, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (12300 : Nat).testBit i.val) :=
  Core.mk_realises 12300 (dec_false fact138) (dec_false fact139) (dec_true fact143) (dec_true fact150) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact165) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_false fact168) (dec_true fact175) (dec_true fact176) (dec_false fact178) (dec_false fact179) (dec_false fact182) (dec_false fact183) (dec_false fact186) (dec_false fact187) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact202) (dec_false fact203) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12300 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact205, fact177⟩, realises92⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact216, fact217, fact218, fact215, fact219, fact220, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact215) (dec_true fact219) (dec_true fact220) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact239, fact221⟩, realises93⟩
-- 0011000000011100010000000000: sum(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact240, fact242, fact243, fact244, fact245, fact241, fact246, fact247, fact248, fact249, fact250, fact252, fact253, fact254, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (145420 : Nat).testBit i.val) :=
  Core.mk_realises 145420 (dec_false fact240) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_false fact241) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145420 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact272, fact273⟩, realises100⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact274, fact276, fact277, fact278, fact279, fact275, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false fact274) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_false fact279) (dec_false fact275) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact302, fact303⟩, realises102⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact304, fact306, fact142, fact149, fact153, fact155, fact157, fact164, fact199, fact170, fact167, fact251, fact174, fact309, fact257, fact152, fact181, fact256, fact185, fact314, fact192, fact317, fact319, fact166, fact197, fact201, fact200, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact304) (dec_false fact306) (dec_true fact142) (dec_true fact149) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact164) (dec_false fact199) (dec_false fact170) (dec_false fact167) (dec_true fact251) (dec_true fact174) (dec_true fact309) (dec_false fact257) (dec_false fact152) (dec_false fact181) (dec_true fact256) (dec_false fact185) (dec_false fact314) (dec_false fact192) (dec_false fact317) (dec_false fact319) (dec_true fact166) (dec_false fact197) (dec_false fact201) (dec_false fact200) (dec_true fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact144, fact148⟩, realises103⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨Shared01.fact62, Shared01.fact54, Shared01.fact43, Shared01.fact80, Shared01.fact40, Shared01.fact76, Shared01.fact56, Shared01.fact42, Shared01.fact70, Shared01.fact77, Shared01.fact61, Shared01.fact74, Shared01.fact78, Shared01.fact68, Shared01.fact49, Shared01.fact44, Shared01.fact71, Shared01.fact45, Shared01.fact60, Shared01.fact75, Shared01.fact81, Shared01.fact67, Shared01.fact69, Shared01.fact72, Shared01.fact55, Shared01.fact51, Shared01.fact52, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false Shared01.fact62) (dec_false Shared01.fact54) (dec_true Shared01.fact43) (dec_true Shared01.fact80) (dec_true Shared01.fact40) (dec_true Shared01.fact76) (dec_true Shared01.fact56) (dec_true Shared01.fact42) (dec_true Shared01.fact70) (dec_true Shared01.fact77) (dec_true Shared01.fact61) (dec_true Shared01.fact74) (dec_true Shared01.fact78) (dec_true Shared01.fact68) (dec_false Shared01.fact49) (dec_true Shared01.fact44) (dec_true Shared01.fact71) (dec_true Shared01.fact45) (dec_true Shared01.fact60) (dec_false Shared01.fact75) (dec_false Shared01.fact81) (dec_false Shared01.fact67) (dec_false Shared01.fact69) (dec_false Shared01.fact72) (dec_true Shared01.fact55) (dec_true Shared01.fact51) (dec_true Shared01.fact52) (dec_true fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared01.fact39, Shared01.fact41⟩, realises172⟩
-- 0011111111111101111010011110: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (SequentialSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (SeqCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat (ℕ → Bool))) ∧ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(ExtremallyDisconnected (ℕ → Bool))) ∧ (¬(TopologyByExample.FSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) := ⟨Shared03.fact77, Shared03.fact60, Shared03.fact42, Shared03.fact97, Shared03.fact85, Shared03.fact63, Shared03.fact64, Shared03.fact83, Shared03.fact84, Shared03.fact89, Shared03.fact67, Shared03.fact87, Shared03.fact76, Shared03.fact80, Shared03.fact55, fact320, Shared03.fact86, Shared03.fact47, Shared03.fact66, Shared03.fact88, Shared03.fact98, Shared03.fact79, Shared03.fact81, Shared03.fact46, Shared03.fact70, Shared03.fact71, Shared03.fact59, Shared03.fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (ℕ → Bool) = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  Core.mk_realises 127385596 (dec_false Shared03.fact77) (dec_false Shared03.fact60) (dec_true Shared03.fact42) (dec_true Shared03.fact97) (dec_true Shared03.fact85) (dec_true Shared03.fact63) (dec_true Shared03.fact64) (dec_true Shared03.fact83) (dec_true Shared03.fact84) (dec_true Shared03.fact89) (dec_true Shared03.fact67) (dec_true Shared03.fact87) (dec_true Shared03.fact76) (dec_true Shared03.fact80) (dec_false Shared03.fact55) (dec_true fact320) (dec_true Shared03.fact86) (dec_true Shared03.fact47) (dec_true Shared03.fact66) (dec_false Shared03.fact88) (dec_true Shared03.fact98) (dec_false Shared03.fact79) (dec_false Shared03.fact81) (dec_true Shared03.fact46) (dec_true Shared03.fact70) (dec_true Shared03.fact71) (dec_true Shared03.fact59) (dec_false Shared03.fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact45, Shared03.fact73⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
