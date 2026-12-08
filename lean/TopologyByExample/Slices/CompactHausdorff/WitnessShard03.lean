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
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
  propLogic63 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
private theorem fact5 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact6 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic21 _ _ _ fact6 fact0 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact8 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic63 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact9 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact10 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact11 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic29 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact12 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic63 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact14 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic29 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact14 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic63 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact18 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact19 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact20 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact19 Shared00.fact52 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact21 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact22 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact23 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic15 _ _ _ _ fact21 fact22 fact11 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact24 : ¬(FirstCountableTopology (sp1)) :=
  propLogic63 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic51 _ _ _ _ _ fact21 fact22 fact19 fact11 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic63 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact27 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic38 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact28 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact29 : ¬(SequentialSpace (sp1)) :=
  propLogic63 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic63 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic51 _ _ _ _ _ fact21 fact22 fact19 fact11 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact32 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic63 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact33 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic43 _ _ _ fact10 fact22 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact34 : ¬(SeqCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact35 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic45 _ _ _ fact18 fact2 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact36 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic93 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic93 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact38 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact39 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 _ _ _ fact22 fact14 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact40 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic63 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact41 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact43 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic63 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact44 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic44 _ _ _ _ fact21 fact22 fact33 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact45 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact83 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact47 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic14 _ _ _ _ fact5 fact22 fact35 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact48 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact49 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic63 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact50 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic63 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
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
  have h96 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) fact14 h97
  exact h96
private theorem fact52 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact21 Shared00.fact41 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact53 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact59 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact54 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic21 _ _ _ fact19 fact16 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact57 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact58 : ¬(PreconnectedSpace (sp1)) :=
  have _h110 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have _h111 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact59 : CompactSpace (sp1) :=
  propLogic65 _ _ _ fact21 Shared00.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact60 : T2Space (sp1) :=
  propLogic65 _ _ _ fact22 Shared00.fact61 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact61 : ¬(Finite (sp2)) :=
  propLogic81 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic81 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact64 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic81 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact65 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic81 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic81 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact67 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic142 _ _ Shared01.fact108 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact68 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
private theorem fact69 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic82 _ _ _ fact19 fact68 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(FirstCountableTopology (sp2)) :=
  propLogic81 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic81 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact72 : ¬(SequentialSpace (sp2)) :=
  propLogic81 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact73 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic81 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic81 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact75 : ¬(SeqCompactSpace (sp2)) :=
  propLogic81 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact76 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic88 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact77 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic88 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact78 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic81 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact79 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic81 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact80 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic81 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact81 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic81 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic81 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact83 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h163 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h164 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic143 _ _ Shared01.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic86 _ _ _ fact83 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact85 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic81 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact86 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic81 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact87 : CompactSpace (Circle × Circle) :=
  propLogic142 _ _ Shared01.fact71 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact88 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic92 _ _ _ _ _ fact21 fact87 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact89 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic142 _ _ Shared01.fact87 Shared01.fact87 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact90 : TopologyByExample.DyadicSpace (sp2) :=
  propLogic82 _ _ _ fact18 fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact91 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic81 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact92 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic81 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact93 : ¬(PreconnectedSpace (sp2)) :=
  have _h184 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have h186 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h186
  have h187 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h187
  have _h185 : Nonempty (Circle × Circle) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact94 : CompactSpace (sp2) :=
  propLogic82 _ _ _ fact21 fact87 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact95 : T2Space (Circle × Circle) :=
  propLogic142 _ _ Shared01.fact73 Shared01.fact73 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact96 : T2Space (sp2) :=
  propLogic82 _ _ _ fact22 fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact97 : ¬(Finite (sp0)) :=
  propLogic63 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact98 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic63 _ _ _ fact7 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact99 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact100 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact101 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic63 _ _ _ fact0 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic63 _ _ _ fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact103 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact19 Shared02.fact115 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact104 : ¬(FirstCountableTopology (sp0)) :=
  propLogic63 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact105 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic63 _ _ _ fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact106 : ¬(SequentialSpace (sp0)) :=
  propLogic63 _ _ _ fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact107 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic63 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact108 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic63 _ _ _ fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact109 : ¬(SeqCompactSpace (sp0)) :=
  propLogic63 _ _ _ fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic93 _ _ _ fact35 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact111 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic93 _ _ _ fact10 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact112 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic63 _ _ _ fact15 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact113 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic63 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact114 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic63 _ _ _ fact14 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact115 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic63 _ _ _ fact42 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic63 _ _ _ fact44 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact117 : ZeroDimensionalSpace (sp0) :=
  propLogic65 _ _ _ fact4 Shared02.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact118 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic63 _ _ _ fact48 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic63 _ _ _ fact47 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact120 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact21 Shared02.fact106 fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact121 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic61 _ _ _ Shared02.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact122 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic63 _ _ _ fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact123 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic63 _ _ _ fact56 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact124 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact125 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact126 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic109 _ _ _ fact4 fact125 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact127 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact128 : TotallyDisconnectedSpace (sp0) :=
  propLogic65 _ _ _ fact127 Shared02.fact136 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact129 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic17 _ _ _ fact19 fact1 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact130 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact131 : ¬(DiscreteTopology (sp0)) :=
  propLogic63 _ _ _ fact130 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact132 : ¬(PreconnectedSpace (sp0)) :=
  propLogic6 _ _ _ fact128 fact131 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact133 : CompactSpace (sp0) :=
  propLogic65 _ _ _ fact21 Shared02.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact134 : T2Space (sp0) :=
  propLogic65 _ _ _ fact22 Shared02.fact124 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact135 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic11 _ _ fact11 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact136 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact135 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact137 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact138 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic6 _ _ _ fact4 fact137 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact139 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact140 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ fact139 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact141 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact142 : ¬(SecondCountableTopology (sp7)) :=
  propLogic69 _ _ fact141 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact143 : ¬(SecondCountableTopology (sp3)) :=
  have _h287 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact142 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact144 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact145 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact146 : ¬(Countable (sp3)) :=
  have _h291 : Nonempty (ℕ → Bool) := inferInstance
  have _h292 : Nonempty (sp7) := inferInstance
  propLogic81 _ _ _ fact145 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact147 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact148 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact147 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact149 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
private theorem fact150 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic0 _ _ fact149 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem fact151 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic138 _ _ fact150 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)))
private theorem fact152 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ fact148 fact151 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact153 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact136 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact154 : CompactSpace (sp7) :=
  propLogic83 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
private theorem fact155 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h310 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h309 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact155 h310
    exact h309
private theorem fact157 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact158 : T2Space (sp7) :=
  propLogic84 _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact159 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic27 _ _ _ _ fact154 fact158 fact151 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp7)) (h3 := h3))
private theorem fact160 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic144 _ _ _ fact153 fact159 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact161 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact162 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic69 _ _ fact161 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact163 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)))
private theorem fact164 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h319 : Nonempty (ℕ → Bool) := inferInstance
  have _h320 : Nonempty (sp7) := inferInstance
  propLogic86 _ _ _ fact163 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact165 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic141 _ _ fact140 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact166 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h325 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact165 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact167 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic141 _ _ fact139 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact168 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h330 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact167 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact169 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact170 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact171 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact172 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact173 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact174 : ¬(FirstCountableTopology (sp7)) :=
  propLogic85 _ _ _ fact169 fact173 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact175 : ¬(FirstCountableTopology (sp3)) :=
  have _h341 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact174 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact176 : T1Space (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact134 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact177 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := by
  have h348 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp7)) → (FirstCountableTopology (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp7))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp7))
  have h347 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := propLogic52 (TopologyByExample.CountablyTightSpace (sp7)) (FirstCountableTopology (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact177 fact174 h348
  exact h347
private theorem fact179 : SeqCompactSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact132 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact180 : ¬(Finite (ℕ → Bool)) :=
  propLogic11 _ _ fact145 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact181 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic13 _ _ _ fact179 fact180 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact182 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic145 _ _ _ _ _ _ _ fact176 fact178 fact181 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact183 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact184 : ¬(SequentialSpace (sp7)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
private theorem fact185 : ¬(SequentialSpace (sp3)) :=
  have _h358 : Nonempty (ℕ → Bool) := inferInstance
  have _h359 : Nonempty (sp7) := inferInstance
  propLogic146 _ _ _ fact184 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact186 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have _h363 : Nonempty (sp7) := inferInstance
  propLogic146 _ _ _ fact178 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact187 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact188 : SeqCompactSpace (sp7) :=
  propLogic87 _ _ fact187 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
private theorem fact189 : SeqCompactSpace (sp3) :=
  propLogic144 _ _ _ fact179 fact188 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact190 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h370 : Nonempty (ℕ → Bool) := inferInstance
  have _h371 : Nonempty (sp7) := inferInstance
  propLogic88 _ _ _ fact181 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact191 : T2Space (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact133 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact192 : T2Space (sp3) :=
  propLogic144 _ _ _ fact191 fact158 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact193 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic50 _ _ _ fact192 fact189 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact194 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h380 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact162 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact195 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact196 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic69 _ _ fact195 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)))
private theorem fact197 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h387 : Nonempty (ℕ → Bool) := inferInstance
  have _h388 : Nonempty (sp7) := inferInstance
  propLogic146 _ _ _ fact196 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact198 : FirstCountableTopology (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact129 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact199 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic114 _ _ Shared03.fact117 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact200 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic115 _ _ _ _ _ _ _ _ _ fact162 fact176 fact198 fact199 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact201 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact202 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic141 _ _ fact201 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)))
private theorem fact203 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h401 : Nonempty (ℕ → Bool) := inferInstance
  have _h402 : Nonempty (sp7) := inferInstance
  propLogic146 _ _ _ fact202 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic114 _ _ Shared03.fact117 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h407 : Nonempty (ℕ → Bool) := inferInstance
  have _h408 : Nonempty (sp7) := inferInstance
  propLogic81 _ _ _ fact204 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact207 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact208 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact209 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic17 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
private theorem fact210 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic69 _ _ fact209 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  have _h420 : Nonempty (sp7) := inferInstance
  propLogic86 _ _ _ fact210 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact212 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact213 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic6 _ _ _ fact191 fact212 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact214 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h427 : Nonempty (sp7) := inferInstance
  propLogic69 _ _ fact213 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact215 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact116 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact216 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ _ fact215 fact191 fact181 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h434 : Nonempty (ℕ → Bool) := inferInstance
  have _h435 : Nonempty (sp7) := inferInstance
  propLogic147 _ _ _ fact216 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h438 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h437 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic11 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact200 h438
  exact h437
private theorem fact219 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact220 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty (sp7) := inferInstance
  propLogic86 _ _ _ fact219 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact221 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7)))
private theorem fact222 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)))
private theorem fact223 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic11 _ _ fact222 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact224 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h452 : Nonempty (ℕ → Bool) := inferInstance
  have _h453 : Nonempty (sp7) := inferInstance
  propLogic86 _ _ _ fact223 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact225 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h456 : Nonempty (ℕ → Bool) := inferInstance
  have _h457 : Nonempty (sp7) := inferInstance
  propLogic86 _ _ _ fact222 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact226 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic106 _ _ Shared03.fact118 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact227 : ¬(PreconnectedSpace (sp3)) :=
  have _h462 : Nonempty (ℕ → Bool) := inferInstance
  have _h463 : Nonempty (sp7) := inferInstance
  propLogic81 _ _ _ fact226 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact228 : CompactSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact113 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact229 : CompactSpace (sp3) :=
  propLogic144 _ _ _ fact228 fact154 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact230 : ¬(SecondCountableTopology (sp5)) :=
  have _h471 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic69 _ _ fact142 («conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact231 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact232 : ¬(Countable (sp5)) :=
  have _h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h476 : Nonempty (sp7) := inferInstance
  propLogic63 _ _ _ Shared01.fact86 («conditional_rule.product-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact233 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic3 _ _ _ Shared01.fact75 fact151 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact234 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic3 _ _ _ Shared01.fact112 fact159 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h483 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h484 : Nonempty (sp7) := inferInstance
  propLogic61 _ _ _ fact163 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact236 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h487 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic69 _ _ fact165 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact237 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h490 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic69 _ _ fact167 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact238 : ¬(FirstCountableTopology (sp5)) :=
  have _h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic69 _ _ fact174 («conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact239 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic148 _ _ _ _ _ _ _ Shared01.fact111 fact178 Shared01.fact100 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact240 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact241 : ¬(SequentialSpace (sp5)) :=
  have _h500 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h501 : Nonempty (sp7) := inferInstance
  propLogic62 _ _ _ fact184 («conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact242 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h504 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h505 : Nonempty (sp7) := inferInstance
  propLogic62 _ _ _ fact178 («conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact243 : SeqCompactSpace (sp5) :=
  propLogic3 _ _ _ Shared01.fact110 fact188 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact244 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h510 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h511 : Nonempty (sp7) := inferInstance
  propLogic93 _ _ _ Shared01.fact100 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact245 : T2Space (sp5) :=
  propLogic3 _ _ _ Shared01.fact73 fact158 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact246 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic50 _ _ _ fact245 fact243 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact247 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h518 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic69 _ _ fact162 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact248 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h521 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h522 : Nonempty (sp7) := inferInstance
  propLogic62 _ _ _ fact196 («conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact249 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic140 _ _ _ _ _ _ _ _ _ fact162 Shared01.fact111 Shared01.fact74 Shared01.fact95 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact250 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h527 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h528 : Nonempty (sp7) := inferInstance
  propLogic62 _ _ _ fact202 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h531 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h532 : Nonempty (sp7) := inferInstance
  propLogic63 _ _ _ Shared01.fact107 («conditional_rule.product-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h535 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h536 : Nonempty (sp7) := inferInstance
  propLogic63 _ _ _ Shared01.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact253 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h539 : Nonempty (sp7) := inferInstance
  propLogic69 _ _ Shared01.fact99 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact254 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h542 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h543 : Nonempty (sp7) := inferInstance
  propLogic94 _ _ _ Shared01.fact101 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact255 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h546 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h547 : Nonempty (sp7) := inferInstance
  propLogic95 _ _ _ _ _ Shared01.fact71 Shared01.fact104 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact256 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h550 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h551 : Nonempty (sp7) := inferInstance
  propLogic61 _ _ _ fact219 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact257 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h554 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h555 : Nonempty (sp7) := inferInstance
  propLogic61 _ _ _ fact223 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact258 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h558 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h559 : Nonempty (sp7) := inferInstance
  propLogic61 _ _ _ fact222 («conditional_rule.product-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact259 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ Shared01.fact70 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact260 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
private theorem fact261 : PreconnectedSpace (sp7) :=
  propLogic149 _ _ _ fact172 fact207 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
private theorem fact262 : PreconnectedSpace (sp5) :=
  propLogic3 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact263 : CompactSpace (sp5) :=
  propLogic3 _ _ _ Shared01.fact71 fact154 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact264 : ¬(Finite (sp6)) :=
  propLogic63 _ _ _ Shared01.fact94 («conditional_rule.sum-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact265 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic61 _ _ _ fact165 («conditional_rule.sum-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact266 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact265 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact267 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ Shared01.fact75 fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact268 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic65 _ _ _ Shared01.fact112 fact159 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact269 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic61 _ _ _ fact163 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact270 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ fact167 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (sp7)))
private theorem fact271 : ¬(FirstCountableTopology (sp6)) :=
  propLogic61 _ _ _ fact174 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact272 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic61 _ _ _ fact221 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (sp7)))
private theorem fact273 : ¬(SequentialSpace (sp6)) :=
  propLogic61 _ _ _ fact184 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (sp7)))
private theorem fact274 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic61 _ _ _ fact178 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : TopologyByExample.RadialSpace (sp7) := by
  first
  | infer_instance
  |
    have h595 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp7)) := by
      clear * - 
      let X : Type _ := sp7
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp7))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp7))
    have h594 : TopologyByExample.RadialSpace (sp7) := propLogic1 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (TopologyByExample.RadialSpace (sp7)) fact177 h595
    exact h594
private theorem fact276 : TopologyByExample.RadialSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact106 fact275 («conditional_rule.sum-radial» (X := (Circle)) (Y := (sp7)))
private theorem fact277 : SeqCompactSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact110 fact188 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact278 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic93 _ _ _ Shared01.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h605 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h604 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact155 h605
    exact h604
private theorem fact280 : CompletelyNormalSpace (sp7) :=
  propLogic90 _ _ _ _ fact279 fact156 fact157 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
private theorem fact281 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp7)))
private theorem fact282 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic68 _ _ _ Shared01.fact81 fact281 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (sp7)))
private theorem fact283 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic61 _ _ _ fact162 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact284 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic61 _ _ _ fact196 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (sp7)))
private theorem fact285 : CompletelyNormalSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact77 fact280 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact286 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic61 _ _ _ fact202 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact107 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact289 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic63 _ _ _ Shared01.fact99 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (sp7)))
private theorem fact290 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact101 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (sp7)))
private theorem fact291 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared01.fact71 fact154 Shared01.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact292 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic61 _ _ _ fact219 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact293 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact223 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact294 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact222 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact295 : ¬(PreconnectedSpace (sp6)) :=
  have _h634 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h635 : Nonempty (sp7) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (sp7)))
private theorem fact296 : CompactSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact71 fact154 («conditional_rule.sum-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact297 : T2Space (sp6) :=
  propLogic65 _ _ _ Shared01.fact73 fact158 («conditional_rule.sum-t2» (X := (Circle)) (Y := (sp7)))
private theorem fact298 : ¬(Finite (sp4)) :=
  propLogic81 _ _ _ fact180 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact299 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic86 _ _ _ fact165 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact300 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact301 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic82 _ _ _ fact148 fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact302 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic82 _ _ _ fact153 fact159 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact303 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic86 _ _ _ fact163 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact304 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic86 _ _ _ fact167 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact305 : ¬(FirstCountableTopology (sp4)) :=
  propLogic86 _ _ _ fact174 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact306 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic86 _ _ _ fact221 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact307 : ¬(SequentialSpace (sp4)) :=
  propLogic86 _ _ _ fact184 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact308 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic86 _ _ _ fact178 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact309 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h665 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h664 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact309 h665
    exact h664
private theorem fact311 : TopologyByExample.RadialSpace (sp4) :=
  propLogic82 _ _ _ fact310 fact275 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact312 : SeqCompactSpace (sp4) :=
  propLogic82 _ _ _ fact179 fact188 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact313 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic88 _ _ _ fact181 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h674 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h673 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact309 h674
    exact h673
private theorem fact315 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic7 _ _ fact314 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact316 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic89 _ _ _ fact315 fact281 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact317 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic86 _ _ _ fact162 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact318 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic86 _ _ _ fact196 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact319 : CompletelyNormalSpace (sp4) :=
  propLogic82 _ _ _ fact314 fact280 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic86 _ _ _ fact202 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic81 _ _ _ fact204 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic86 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact323 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic81 _ _ _ fact213 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact324 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic81 _ _ _ fact216 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h694 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp7
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h693 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic133 (CompactSpace (sp7)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact228 fact154 fact309 fact177 h694
    exact h693
private theorem fact326 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic86 _ _ _ fact219 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact327 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic86 _ _ _ fact223 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact328 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic86 _ _ _ fact222 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact329 : ¬(PreconnectedSpace (sp4)) :=
  have _h702 : Nonempty (ℕ → Bool) := inferInstance
  have _h703 : Nonempty (sp7) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact330 : CompactSpace (sp4) :=
  propLogic82 _ _ _ fact228 fact154 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact331 : T2Space (sp4) :=
  propLogic82 _ _ _ fact191 fact158 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact332 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact333 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact334 : ¬(Countable (sp7)) :=
  propLogic141 _ _ fact333 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)))
private theorem fact335 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic11 _ _ fact172 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact336 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact170 fact335 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem fact337 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)))
private theorem fact338 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
private theorem fact339 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact340 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic5 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
private theorem fact341 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic19 _ _ _ fact338 fact340 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic141 _ _ fact341 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
private theorem fact343 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ fact139 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact344 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact207 fact343 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)))
private theorem fact345 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic69 _ _ fact344 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact346 : CompletelyRegularSpace (sp7) :=
  propLogic150 _ _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
private theorem fact347 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic14 _ _ _ _ fact346 fact158 fact337 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
private theorem fact348 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact119 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact349 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact131 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact350 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem fact351 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact352 : SequentialSpace (ℕ → Bool) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact353 : SecondCountableTopology (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact128 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact354 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact355 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact356 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact357 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
private theorem fact358 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact115 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact359 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact124 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem fact360 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact120 (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
private theorem fact361 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact121 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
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
theorem witness54 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact61, fact63, fact64, fact65, fact66, fact62, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact84, fact85, fact86, fact88, fact90, fact91, fact92, fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact62) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact94, fact96⟩, realises54⟩
-- 0000001000000110000010000000: sum(cantor-cube-two-to-c, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact97, fact99, fact100, fact101, fact102, fact98, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  Core.mk_realises 1073216 (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact98) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact133, fact134⟩, realises56⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact2, fact136, fact11, fact0, fact16, fact7, fact19, fact23, fact25, fact28, fact27, fact31, fact33, fact35, fact10, fact15, fact39, fact14, fact42, fact44, fact4, fact48, fact47, fact51, fact18, fact54, fact56, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact2) (dec_false fact136) (dec_false fact11) (dec_false fact0) (dec_false fact16) (dec_false fact7) (dec_true fact19) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact27) (dec_false fact31) (dec_false fact33) (dec_true fact35) (dec_true fact10) (dec_false fact15) (dec_false fact39) (dec_false fact14) (dec_false fact42) (dec_false fact44) (dec_true fact4) (dec_false fact48) (dec_false fact47) (dec_false fact51) (dec_true fact18) (dec_false fact54) (dec_false fact56) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact21, fact22⟩, realises57⟩
-- 0011000000001100000000000000: product(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) := ⟨fact144, fact146, fact152, fact160, fact164, fact166, fact168, fact175, fact183, fact185, fact186, fact182, fact189, fact190, fact193, fact194, fact197, fact200, fact203, fact205, fact211, fact214, fact217, fact218, fact220, fact224, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (12300 : Nat).testBit i.val) :=
  Core.mk_realises 12300 (dec_false fact144) (dec_false fact146) (dec_true fact152) (dec_true fact160) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact175) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact182) (dec_true fact189) (dec_true fact190) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact200) (dec_false fact203) (dec_false fact205) (dec_false fact211) (dec_false fact214) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact224) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12300 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact229, fact192⟩, realises92⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact240, fact241, fact242, fact239, fact243, fact244, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact239) (dec_true fact243) (dec_true fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact263, fact245⟩, realises93⟩
-- 0011000000011100010000000000: sum(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact264, fact266, fact267, fact268, fact269, fact265, fact270, fact271, fact272, fact273, fact274, fact276, fact277, fact278, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (145420 : Nat).testBit i.val) :=
  Core.mk_realises 145420 (dec_false fact264) (dec_false fact266) (dec_true fact267) (dec_true fact268) (dec_false fact269) (dec_false fact265) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145420 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact296, fact297⟩, realises100⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact298, fact300, fact301, fact302, fact303, fact299, fact304, fact305, fact306, fact307, fact308, fact311, fact312, fact313, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false fact298) (dec_false fact300) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact299) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact330, fact331⟩, realises102⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact332, fact334, fact151, fact159, fact163, fact165, fact167, fact174, fact221, fact184, fact178, fact275, fact188, fact337, fact281, fact162, fact196, fact280, fact202, fact342, fact210, fact345, fact347, fact177, fact219, fact223, fact222, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact332) (dec_false fact334) (dec_true fact151) (dec_true fact159) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact174) (dec_false fact221) (dec_false fact184) (dec_false fact178) (dec_true fact275) (dec_true fact188) (dec_true fact337) (dec_false fact281) (dec_false fact162) (dec_false fact196) (dec_true fact280) (dec_false fact202) (dec_false fact342) (dec_false fact210) (dec_false fact345) (dec_false fact347) (dec_true fact177) (dec_false fact219) (dec_false fact223) (dec_false fact222) (dec_true fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact154, fact158⟩, realises103⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨Shared01.fact94, Shared01.fact86, Shared01.fact75, Shared01.fact112, Shared01.fact72, Shared01.fact108, Shared01.fact88, Shared01.fact74, Shared01.fact102, Shared01.fact109, Shared01.fact93, Shared01.fact106, Shared01.fact110, Shared01.fact100, Shared01.fact81, Shared01.fact76, Shared01.fact103, Shared01.fact77, Shared01.fact92, Shared01.fact107, Shared01.fact113, Shared01.fact99, Shared01.fact101, Shared01.fact104, Shared01.fact87, Shared01.fact83, Shared01.fact84, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false Shared01.fact94) (dec_false Shared01.fact86) (dec_true Shared01.fact75) (dec_true Shared01.fact112) (dec_true Shared01.fact72) (dec_true Shared01.fact108) (dec_true Shared01.fact88) (dec_true Shared01.fact74) (dec_true Shared01.fact102) (dec_true Shared01.fact109) (dec_true Shared01.fact93) (dec_true Shared01.fact106) (dec_true Shared01.fact110) (dec_true Shared01.fact100) (dec_false Shared01.fact81) (dec_true Shared01.fact76) (dec_true Shared01.fact103) (dec_true Shared01.fact77) (dec_true Shared01.fact92) (dec_false Shared01.fact107) (dec_false Shared01.fact113) (dec_false Shared01.fact99) (dec_false Shared01.fact101) (dec_false Shared01.fact104) (dec_true Shared01.fact87) (dec_true Shared01.fact83) (dec_true Shared01.fact84) (dec_true fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared01.fact71, Shared01.fact73⟩, realises172⟩
-- 0011111111111101111010011110: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (SequentialSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (SeqCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat (ℕ → Bool))) ∧ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(ExtremallyDisconnected (ℕ → Bool))) ∧ (¬(TopologyByExample.FSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) := ⟨fact180, fact145, fact148, fact153, fact348, fact349, fact350, fact198, fact351, fact352, fact355, fact310, fact179, fact181, fact315, fact356, fact357, fact314, fact354, fact204, fact358, fact213, fact216, fact309, fact359, fact360, fact361, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (ℕ → Bool) = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  Core.mk_realises 127385596 (dec_false fact180) (dec_false fact145) (dec_true fact148) (dec_true fact153) (dec_true fact348) (dec_true fact349) (dec_true fact350) (dec_true fact198) (dec_true fact351) (dec_true fact352) (dec_true fact355) (dec_true fact310) (dec_true fact179) (dec_true fact181) (dec_false fact315) (dec_true fact356) (dec_true fact357) (dec_true fact314) (dec_true fact354) (dec_false fact204) (dec_true fact358) (dec_false fact213) (dec_false fact216) (dec_true fact309) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨fact228, fact191⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
