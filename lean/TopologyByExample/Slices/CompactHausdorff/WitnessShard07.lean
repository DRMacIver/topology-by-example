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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h2 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h1 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic148 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared02.fact78 Shared02.fact75 Shared02.fact79 h2
  exact h1
private theorem fact1 : Cardinal.mk Bool < Cardinal.continuum :=
  propLogic1 _ _ Shared03.fact158 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Bool)))
private theorem fact2 : Cardinal.mk Bool ≤ Cardinal.continuum :=
  propLogic1 _ _ fact1 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Bool)) (h1 := h1))
private theorem fact3 : ∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ Shared03.fact166 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Bool)))
private theorem fact4 : FrechetUrysohnSpace Bool :=
  propLogic7 _ _ Shared03.fact163 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
private theorem fact5 : SequentialSpace Bool :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
private theorem fact6 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic1 _ _ Shared03.fact162 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
private theorem fact7 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
private theorem fact8 : TopologyByExample.RadialSpace Bool :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Bool)))
private theorem fact9 : ¬(TopologyByExample.ContainsBetaNat Bool) :=
  propLogic17 _ _ _ Shared03.fact169 Shared03.fact167 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Bool)))
private theorem fact10 : PerfectlyNormalSpace Bool :=
  propLogic7 _ _ Shared03.fact155 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
private theorem fact11 : TopologyByExample.HereditarilyParacompactSpace Bool :=
  propLogic1 _ _ Shared03.fact155 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Bool)))
private theorem fact12 : CompletelyNormalSpace Bool :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h28 : (CompactSpace Bool) → (T2Space Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Bool
      intro h1 h2 h3
      let : CompactSpace Bool := h1
      let : T2Space Bool := h2
      let : Countable Bool := h3
      exact («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h27 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic28 (CompactSpace Bool) (Countable Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (T2Space Bool) Shared03.fact149 Shared03.fact169 Shared03.fact158 h28
    exact h27
private theorem fact14 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ _ Shared01.fact113 Shared01.fact127 (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
private theorem fact16 : ¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic46 _ _ _ _ Shared01.fact112 Shared01.fact113 fact15 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact17 : T1Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ Shared01.fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact18 : ¬(DiscreteTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic12 _ _ fact15 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact19 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic22 _ _ _ Shared01.fact122 fact18 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact20 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic34 _ _ _ fact17 fact19 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
private theorem fact21 : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
private theorem fact22 : ¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic8 _ _ _ Shared01.fact113 fact19 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact23 : ¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic27 _ _ _ _ _ Shared01.fact112 Shared01.fact113 fact14 Shared01.fact119 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := by
  have h46 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FirstCountableCorsonNonEberlein.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
  have h45 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := propLogic50 (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) Shared01.fact120 Shared01.fact133 h46
  exact h45
private theorem fact25 : ¬(SecondCountableTopology (sp0)) :=
  have _h49 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ Shared01.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact26 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact25 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact27 : ¬(Countable (sp0)) :=
  have _h53 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h54 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact28 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic33 _ _ _ Shared01.fact5 Shared01.fact115 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact29 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic33 _ _ _ Shared01.fact37 Shared01.fact138 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact30 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h61 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h62 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h65 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact32 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h68 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact33 : FirstCountableTopology (sp0) :=
  propLogic33 _ _ _ Shared01.fact4 Shared01.fact114 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact34 : FrechetUrysohnSpace (sp0) :=
  propLogic7 _ _ fact33 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp0)))
private theorem fact35 : SequentialSpace (sp0) :=
  propLogic63 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 Shared01.fact123 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact36 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic64 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 Shared01.fact124 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact37 : TopologyByExample.RadialSpace (sp0) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact38 : SeqCompactSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact22 Shared01.fact137 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact39 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h83 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h84 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic65 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact40 : T2Space (sp0) :=
  propLogic33 _ _ _ Shared01.fact3 Shared01.fact113 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact41 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic17 _ _ _ fact40 fact38 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact42 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h91 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact43 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic67 _ _ _ _ _ _ _ _ _ Shared01.fact35 fact17 Shared01.fact114 fact18 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact44 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic4 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h98 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h99 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic68 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h102 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h103 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact47 : ZeroDimensionalSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact8 fact21 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact48 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h108 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact49 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h111 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h112 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic68 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact50 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h115 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h116 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic69 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact51 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h119 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h120 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h123 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h124 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic71 _ _ _ Shared01.fact127 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact53 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact1 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact54 : ¬(PreconnectedSpace (sp0)) :=
  have _h129 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h130 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact55 : CompactSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact2 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact56 : ¬(Finite (sp6)) :=
  propLogic87 _ _ _ Shared02.fact16 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact57 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact23 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact58 : ¬(Countable (sp6)) :=
  propLogic12 _ _ fact57 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact59 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared02.fact1 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact60 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic88 _ _ _ Shared02.fact5 Shared03.fact173 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact61 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact62 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared02.fact7 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact63 : ¬(FirstCountableTopology (sp6)) :=
  propLogic87 _ _ _ Shared02.fact17 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact64 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact20 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact65 : ¬(SequentialSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact30 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact66 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact8 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact19 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact68 : ¬(SeqCompactSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact18 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp6)) :=
  propLogic95 _ _ _ Shared02.fact21 Shared03.fact164 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact70 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic94 _ _ _ Shared02.fact0 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact71 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact28 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact72 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact22 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact73 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact3 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact24 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact29 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact76 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact77 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic87 _ _ _ Shared02.fact13 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact78 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact12 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact79 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ Shared02.fact2 Shared03.fact149 Shared02.fact26 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact80 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact10 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact81 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact11 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact82 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact6 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact83 : ¬(PreconnectedSpace (sp6)) :=
  have _h189 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h191 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h191
  have _h190 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h191
    exact (inferInstance))
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact84 : CompactSpace (sp6) :=
  propLogic88 _ _ _ Shared02.fact2 Shared03.fact149 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact85 : T2Space (sp6) :=
  propLogic88 _ _ _ Shared02.fact14 Shared03.fact169 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact86 : ¬(Finite (sp4)) :=
  propLogic61 _ _ _ Shared02.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : ¬(Countable (sp4)) :=
  propLogic12 _ _ fact87 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact89 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic71 _ _ _ Shared02.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic71 _ _ _ Shared02.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic71 _ _ _ Shared02.fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : ¬(FirstCountableTopology (sp4)) :=
  propLogic71 _ _ _ Shared02.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : FrechetUrysohnSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact96 Shared02.fact130 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : SequentialSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact98 Shared02.fact136 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact85 Shared02.fact137 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : TopologyByExample.RadialSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact108 Shared02.fact131 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : SeqCompactSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact110 Shared02.fact134 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic65 _ _ _ Shared02.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic86 _ _ _ Shared02.fact77 Shared02.fact129 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact102 Shared02.fact120 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : CompletelyNormalSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact76 Shared02.fact121 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact146 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : ZeroDimensionalSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact113 Shared02.fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic61 _ _ _ Shared02.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact109 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic101 _ _ _ _ _ Shared02.fact74 Shared02.fact116 Shared02.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : TotallyDisconnectedSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact104 Shared02.fact151 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact114 : ¬(DiscreteTopology (sp4)) :=
  propLogic61 _ _ _ Shared02.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact115 : ¬(PreconnectedSpace (sp4)) :=
  propLogic8 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact116 : CompactSpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact74 Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact117 : T2Space (sp4) :=
  propLogic76 _ _ _ Shared02.fact92 Shared02.fact117 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact118 : ¬(Finite (sp5)) :=
  propLogic87 _ _ _ Shared02.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact119 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact120 : ¬(Countable (sp5)) :=
  propLogic12 _ _ fact119 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact121 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic88 _ _ _ Shared02.fact72 Shared00.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact122 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic88 _ _ _ Shared02.fact112 Shared00.fact73 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact123 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact124 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared00.fact52 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact125 : ¬(FirstCountableTopology (sp5)) :=
  propLogic92 _ _ _ Shared00.fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact126 : FrechetUrysohnSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact96 Shared00.fact54 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact127 : SequentialSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact98 Shared00.fact55 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact128 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact85 Shared00.fact56 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact129 : TopologyByExample.RadialSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact108 Shared00.fact69 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact130 : SeqCompactSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact110 Shared00.fact46 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact131 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic94 _ _ _ Shared02.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact132 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic95 _ _ _ Shared02.fact77 Shared00.fact47 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact133 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact134 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact102 Shared00.fact53 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact135 : CompletelyNormalSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact76 Shared00.fact42 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact136 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact66 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact138 : ZeroDimensionalSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact113 Shared00.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact139 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic87 _ _ _ Shared02.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact140 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact141 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact74 Shared00.fact41 Shared00.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact142 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact143 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact144 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic87 _ _ _ Shared02.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact145 : TotallyDisconnectedSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact104 Shared00.fact72 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact146 : ¬(DiscreteTopology (sp5)) :=
  propLogic87 _ _ _ Shared02.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact147 : ¬(PreconnectedSpace (sp5)) :=
  propLogic8 _ _ _ fact145 fact146 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact148 : CompactSpace (sp5) :=
  propLogic88 _ _ _ Shared02.fact74 Shared00.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact149 : T2Space (sp5) :=
  propLogic88 _ _ _ Shared02.fact92 Shared00.fact45 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact150 : ¬(Finite (sp2)) :=
  propLogic87 _ _ _ Shared02.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact151 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h330 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared02.fact132 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic92 _ _ _ fact151 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact153 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact152 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact154 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h336 : Nonempty (ℕ → Bool) := inferInstance
  have _h337 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ Shared02.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact155 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ fact154 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact156 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h342 : Nonempty (ℕ → Bool) := inferInstance
  have _h343 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ Shared02.fact118 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact157 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic92 _ _ _ fact156 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact158 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact159 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h350 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared02.fact135 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact160 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ fact159 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact161 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h355 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared02.fact145 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact162 : ¬(FirstCountableTopology (sp2)) :=
  propLogic92 _ _ _ fact161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact163 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact157 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact164 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact163 Shared02.fact115 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact165 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact166 : FrechetUrysohnSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact96 fact165 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact167 : CompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact168 : T2Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact169 : FirstCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact170 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ fact167 fact168 fact169 Shared02.fact136 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact171 : SequentialSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact98 fact170 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact172 : SecondCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact162 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact173 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact174 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact175 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic160 _ _ _ _ _ _ _ fact167 fact168 fact174 Shared02.fact137 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact176 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact85 fact175 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact177 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact178 : TopologyByExample.RadialSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact108 fact177 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact179 : SeqCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact180 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact179 Shared02.fact134 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact181 : SeqCompactSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact110 fact180 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact182 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic94 _ _ _ Shared02.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact183 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact168 Shared02.fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact184 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic17 _ _ _ fact183 fact180 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact185 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic95 _ _ _ Shared02.fact77 fact184 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact186 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h406 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared02.fact149 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact187 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic92 _ _ _ fact186 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact188 : T1Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact170 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact189 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact190 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic81 _ _ _ _ _ _ _ _ _ Shared02.fact149 fact188 fact169 fact189 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact191 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic4 _ _ _ fact183 fact190 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact192 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic92 _ _ _ fact191 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact193 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic92 _ _ _ fact190 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact194 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h423 : Nonempty (ℕ → Bool) := inferInstance
  have _h424 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic143 _ _ _ Shared02.fact146 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact195 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic92 _ _ _ fact194 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact197 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact151 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact198 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact197 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact199 : ZeroDimensionalSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact113 fact198 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact200 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic87 _ _ _ Shared02.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact201 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact202 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact167 Shared02.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact203 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h443 : Nonempty (ℕ → Bool) := inferInstance
  have _h444 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic149 _ _ _ _ _ Shared02.fact116 Shared02.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact74 fact202 fact203 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact205 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact206 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact207 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact208 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact172 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact209 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic141 _ _ _ fact208 Shared02.fact151 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact210 : TotallyDisconnectedSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact104 fact209 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact211 : ¬(DiscreteTopology (sp2)) :=
  propLogic87 _ _ _ Shared02.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact212 : ¬(PreconnectedSpace (sp2)) :=
  propLogic8 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact213 : CompactSpace (sp2) :=
  propLogic88 _ _ _ Shared02.fact74 fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact214 : T2Space (sp2) :=
  propLogic88 _ _ _ Shared02.fact92 fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact215 : ¬(Finite (sp3)) :=
  propLogic87 _ _ _ Shared02.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact216 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h472 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared00.fact65 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact217 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic92 _ _ _ fact216 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact218 : ¬(Countable (sp3)) :=
  propLogic12 _ _ fact217 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact219 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact220 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact219 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact221 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic141 _ _ _ fact220 Shared00.fact40 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact222 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic88 _ _ _ Shared02.fact72 fact221 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact223 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact224 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact223 Shared00.fact73 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact225 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic88 _ _ _ Shared02.fact112 fact224 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact227 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h492 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared00.fact52 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact228 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ fact227 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact229 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h497 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared00.fact50 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact230 : ¬(FirstCountableTopology (sp3)) :=
  propLogic92 _ _ _ fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact231 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact163 Shared00.fact49 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact232 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact233 : FrechetUrysohnSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact96 fact232 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact234 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic159 _ _ _ _ _ _ _ _ _ fact167 fact168 fact169 Shared00.fact55 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact235 : SequentialSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact98 fact234 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact236 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic160 _ _ _ _ _ _ _ fact167 fact168 fact174 Shared00.fact56 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact237 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact85 fact236 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact238 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact239 : TopologyByExample.RadialSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact108 fact238 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact240 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact179 Shared00.fact46 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact241 : SeqCompactSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact110 fact240 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact242 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic94 _ _ _ Shared02.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact243 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact168 Shared00.fact45 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact244 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact243 fact240 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact245 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic95 _ _ _ Shared02.fact77 fact244 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact246 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h532 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared00.fact68 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact247 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic92 _ _ _ fact246 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact248 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic81 _ _ _ _ _ _ _ _ _ Shared00.fact68 fact188 fact169 fact189 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact249 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic4 _ _ _ fact243 fact248 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact250 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic92 _ _ _ fact249 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact251 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic92 _ _ _ fact248 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact252 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h545 : Nonempty (ℕ → Bool) := inferInstance
  have _h546 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic143 _ _ _ Shared00.fact66 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact253 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic92 _ _ _ fact252 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact255 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact197 Shared00.fact43 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact256 : ZeroDimensionalSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact113 fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact257 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic87 _ _ _ Shared02.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact258 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact259 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact167 Shared00.fact41 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact260 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h563 : Nonempty (ℕ → Bool) := inferInstance
  have _h564 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic149 _ _ _ _ _ Shared00.fact41 Shared00.fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact261 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact74 fact259 fact260 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact262 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact89 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact263 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact264 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic87 _ _ _ Shared02.fact81 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact265 : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic141 _ _ _ fact208 Shared00.fact72 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact266 : TotallyDisconnectedSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact104 fact265 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact267 : ¬(DiscreteTopology (sp3)) :=
  propLogic87 _ _ _ Shared02.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact268 : ¬(PreconnectedSpace (sp3)) :=
  propLogic8 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact269 : CompactSpace (sp3) :=
  propLogic88 _ _ _ Shared02.fact74 fact259 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact270 : T2Space (sp3) :=
  propLogic88 _ _ _ Shared02.fact92 fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact271 : ¬(SecondCountableTopology (sp7)) :=
  propLogic74 _ _ Shared02.fact79 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact272 : ¬(Finite (sp7)) :=
  propLogic12 _ _ fact271 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact273 : FirstCountableTopology (sp7) :=
  propLogic62 _ _ Shared02.fact88 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact274 : ¬(Countable (sp7)) :=
  propLogic32 _ _ _ fact273 fact271 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp7)))
private theorem fact275 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic62 _ _ Shared02.fact72 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact276 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic62 _ _ Shared02.fact112 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact277 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic74 _ _ Shared02.fact80 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact278 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic62 _ _ Shared02.fact78 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact279 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic62 _ _ Shared02.fact83 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
private theorem fact280 : FrechetUrysohnSpace (sp7) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact281 : SequentialSpace (sp7) :=
  propLogic62 _ _ Shared02.fact98 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)))
private theorem fact282 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic152 _ _ _ _ Shared02.fact74 Shared02.fact92 Shared02.fact85 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
private theorem fact283 : TopologyByExample.RadialSpace (sp7) :=
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact284 : SeqCompactSpace (sp7) :=
  propLogic62 _ _ Shared02.fact110 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic23 _ _ _ fact284 fact272 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp7)) (h2 := h2))
private theorem fact286 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic73 _ _ Shared02.fact77 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact287 : PerfectlyNormalSpace (sp7) :=
  propLogic62 _ _ Shared02.fact107 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact288 : LindelofSpace (sp7) :=
  propLogic62 _ _ Shared02.fact103 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact289 : HereditarilyLindelofSpace (sp7) :=
  propLogic33 _ _ _ fact288 fact287 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp7)))
private theorem fact290 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ Shared02.fact92 Shared02.fact111 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact291 : RegularSpace (sp7) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact292 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic2 _ _ _ fact289 fact291 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp7)))
private theorem fact293 : CompletelyNormalSpace (sp7) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp7)))
private theorem fact294 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic62 _ _ Shared02.fact84 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact295 : CountablyCompactSpace (sp7) :=
  propLogic62 _ _ Shared02.fact86 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact296 : CompactSpace (sp7) :=
  propLogic141 _ _ _ fact288 fact295 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp7)))
private theorem fact297 : T2Space (sp7) :=
  propLogic7 _ _ Shared02.fact92 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact298 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic35 _ _ _ _ _ fact296 fact297 fact273 fact274 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp7)))
private theorem fact299 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic89 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact300 : PreconnectedSpace (sp7) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact301 : ¬(IndiscreteTopology (sp7)) :=
  propLogic12 _ _ fact271 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic16 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact303 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic74 _ _ Shared02.fact105 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact304 : ¬(PreirreducibleSpace (sp7)) :=
  propLogic12 _ _ fact303 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp7)))
private theorem fact305 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic21 _ _ _ fact300 fact304 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp7)))
private theorem fact306 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic27 _ _ _ _ _ fact296 fact297 fact272 fact286 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp7)) (h4 := h4))
private theorem fact307 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic74 _ _ Shared02.fact93 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact308 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic32 _ _ _ fact273 fact277 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (sp7)))
private theorem fact309 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic73 _ _ Shared02.fact90 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact310 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic73 _ _ Shared02.fact81 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact311 : ¬(SecondCountableTopology (sp1)) :=
  propLogic74 _ _ Shared01.fact136 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact312 : ¬(Finite (sp1)) :=
  propLogic12 _ _ fact311 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact313 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic73 _ _ Shared01.fact129 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact314 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact313 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact315 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic62 _ _ Shared01.fact115 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact316 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic62 _ _ Shared01.fact138 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact317 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic74 _ _ Shared01.fact133 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact318 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic73 _ _ Shared01.fact121 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact319 : FirstCountableTopology (sp1) :=
  propLogic62 _ _ Shared01.fact114 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact320 : FrechetUrysohnSpace (sp1) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp1)))
private theorem fact321 : SequentialSpace (sp1) :=
  propLogic62 _ _ Shared01.fact123 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact322 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic152 _ _ _ _ Shared01.fact112 Shared01.fact113 Shared01.fact124 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact323 : TopologyByExample.RadialSpace (sp1) :=
  propLogic7 _ _ fact320 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact324 : SeqCompactSpace (sp1) :=
  propLogic62 _ _ Shared01.fact137 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact325 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h694 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic89 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact326 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic73 _ _ Shared01.fact119 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact327 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic73 _ _ Shared01.fact134 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact328 : T2Space (sp1) :=
  propLogic7 _ _ Shared01.fact113 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact329 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic60 _ _ Shared01.fact134 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact330 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic4 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact331 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic73 _ _ Shared01.fact130 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact332 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h709 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h712 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact334 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h716 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact335 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic12 _ _ fact334 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp1)))
private theorem fact336 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic74 _ _ fact14 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact337 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact338 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic73 _ _ Shared01.fact127 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact339 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic62 _ _ Shared01.fact120 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact340 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic89 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact341 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact342 : CompactSpace (sp1) :=
  have _h732 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic7 _ _ Shared01.fact112 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨Shared02.fact93, Shared02.fact82, Shared02.fact72, Shared02.fact112, Shared02.fact80, Shared02.fact78, Shared02.fact83, Shared02.fact88, Shared02.fact96, Shared02.fact98, Shared02.fact85, Shared02.fact108, Shared02.fact110, Shared02.fact100, Shared02.fact77, Shared02.fact107, Shared02.fact102, Shared02.fact76, Shared02.fact84, Shared02.fact109, Shared02.fact113, Shared02.fact95, Shared02.fact94, Shared02.fact75, Shared02.fact89, Shared02.fact90, Shared02.fact81, fact0⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false Shared02.fact93) (dec_false Shared02.fact82) (dec_true Shared02.fact72) (dec_true Shared02.fact112) (dec_false Shared02.fact80) (dec_true Shared02.fact78) (dec_true Shared02.fact83) (dec_true Shared02.fact88) (dec_true Shared02.fact96) (dec_true Shared02.fact98) (dec_true Shared02.fact85) (dec_true Shared02.fact108) (dec_true Shared02.fact110) (dec_true Shared02.fact100) (dec_false Shared02.fact77) (dec_true Shared02.fact107) (dec_true Shared02.fact102) (dec_true Shared02.fact76) (dec_true Shared02.fact84) (dec_false Shared02.fact109) (dec_true Shared02.fact113) (dec_false Shared02.fact95) (dec_false Shared02.fact94) (dec_true Shared02.fact75) (dec_false Shared02.fact89) (dec_false Shared02.fact90) (dec_false Shared02.fact81) (dec_false fact0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨Shared02.fact74, Shared02.fact92⟩, realises21⟩
-- 1111111111111001111111111110: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (Finite Bool) ∧ (Countable Bool) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Bool) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.SeparableSpace Bool) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (SequentialSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) ∧ (TopologyByExample.RadialSpace Bool) ∧ (SeqCompactSpace Bool) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat Bool)) ∧ (PerfectlyNormalSpace Bool) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool) ∧ (CompletelyNormalSpace Bool) ∧ (TopologyByExample.HereditarilySeparableSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (ExtremallyDisconnected Bool) ∧ (TopologyByExample.FSpace Bool) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Bool) ∧ (TopologyByExample.EberleinCompactSpace Bool) ∧ (TopologyByExample.CorsonCompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) := ⟨Shared03.fact148, Shared03.fact158, fact2, Shared03.fact173, Shared03.fact155, Shared03.fact166, fact3, Shared03.fact163, fact4, fact5, fact7, fact8, Shared03.fact167, Shared03.fact164, fact9, fact10, fact11, fact12, fact6, Shared03.fact165, Shared03.fact151, Shared03.fact160, Shared03.fact161, fact13, Shared03.fact159, Shared03.fact156, Shared03.fact157, Shared03.fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (Bool) = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  Core.mk_realises 134193151 (dec_true Shared03.fact148) (dec_true Shared03.fact158) (dec_true fact2) (dec_true Shared03.fact173) (dec_true Shared03.fact155) (dec_true Shared03.fact166) (dec_true fact3) (dec_true Shared03.fact163) (dec_true fact4) (dec_true fact5) (dec_true fact7) (dec_true fact8) (dec_true Shared03.fact167) (dec_false Shared03.fact164) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact6) (dec_true Shared03.fact165) (dec_true Shared03.fact151) (dec_true Shared03.fact160) (dec_true Shared03.fact161) (dec_true fact13) (dec_true Shared03.fact159) (dec_true Shared03.fact156) (dec_true Shared03.fact157) (dec_false Shared03.fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact149, Shared03.fact169⟩, realises22⟩
-- 0011000111111100110010000010: first-countable-corson-non-eberlein
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) := ⟨fact14, fact16, Shared01.fact115, Shared01.fact138, Shared01.fact133, Shared01.fact129, Shared01.fact121, Shared01.fact114, Shared01.fact122, Shared01.fact123, Shared01.fact124, Shared01.fact135, Shared01.fact137, fact20, Shared01.fact119, Shared01.fact134, Shared01.fact116, Shared01.fact117, Shared01.fact130, fact15, fact21, fact22, fact23, fact24, Shared01.fact126, Shared01.fact127, Shared01.fact120, Shared01.fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (TopologyByExample.FirstCountableCorsonNonEberlein.Space) = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  Core.mk_realises 68370316 (dec_false fact14) (dec_false fact16) (dec_true Shared01.fact115) (dec_true Shared01.fact138) (dec_false Shared01.fact133) (dec_false Shared01.fact129) (dec_false Shared01.fact121) (dec_true Shared01.fact114) (dec_true Shared01.fact122) (dec_true Shared01.fact123) (dec_true Shared01.fact124) (dec_true Shared01.fact135) (dec_true Shared01.fact137) (dec_true fact20) (dec_false Shared01.fact119) (dec_false Shared01.fact134) (dec_true Shared01.fact116) (dec_true Shared01.fact117) (dec_false Shared01.fact130) (dec_false fact15) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false Shared01.fact126) (dec_false Shared01.fact127) (dec_true Shared01.fact120) (dec_false Shared01.fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FirstCountableCorsonNonEberlein.Space), inferInstance, ⟨Shared01.fact112, Shared01.fact113⟩, realises23⟩
-- 0011000111111100000010000010: product(alexandroff-duplicate-cantor, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact41, fact42, fact44, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  Core.mk_realises 68173708 (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact55, fact40⟩, realises38⟩
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨fact56, fact58, fact59, fact60, fact61, fact57, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact57) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨fact84, fact85⟩, realises79⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact86, fact88, fact89, fact90, fact91, fact87, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact87) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact116, fact117⟩, realises113⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact118, fact120, fact121, fact122, fact123, fact119, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false fact118) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact119) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact148, fact149⟩, realises114⟩
-- 0000000011111100000010000000: sum(double-arrow, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact150, fact153, fact155, fact157, fact158, fact152, fact160, fact162, fact166, fact171, fact176, fact178, fact181, fact182, fact185, fact187, fact192, fact193, fact195, fact196, fact199, fact200, fact201, fact204, fact205, fact206, fact207, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact152) (dec_false fact160) (dec_false fact162) (dec_true fact166) (dec_true fact171) (dec_true fact176) (dec_true fact178) (dec_true fact181) (dec_true fact182) (dec_false fact185) (dec_false fact187) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact213, fact214⟩, realises115⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact215, fact218, fact222, fact225, fact226, fact217, fact228, fact230, fact233, fact235, fact237, fact239, fact241, fact242, fact245, fact247, fact250, fact251, fact253, fact254, fact256, fact257, fact258, fact261, fact262, fact263, fact264, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false fact215) (dec_false fact218) (dec_true fact222) (dec_true fact225) (dec_false fact226) (dec_false fact217) (dec_false fact228) (dec_false fact230) (dec_true fact233) (dec_true fact235) (dec_true fact237) (dec_true fact239) (dec_true fact241) (dec_true fact242) (dec_false fact245) (dec_false fact247) (dec_false fact250) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact269, fact270⟩, realises116⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact273, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact292, fact293, fact294, fact298, fact302, fact305, fact306, fact307, fact308, fact309, fact310, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false fact272) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_true fact273) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_false fact298) (dec_false fact302) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact296, fact297⟩, realises155⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨fact312, fact314, fact315, fact316, fact317, fact313, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact330, fact329, fact331, fact332, fact333, fact335, fact334, fact336, fact337, fact338, fact339, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false fact312) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact313) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact330) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact342, fact328⟩, realises156⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
