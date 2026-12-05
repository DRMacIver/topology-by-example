/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp0 := (OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : T1Space (Ultrafilter ℕ) :=
  propLogic13 (T1Space (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)) : T1Space (Ultrafilter ℕ))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : T0Space (Ultrafilter ℕ) :=
  propLogic13 (T0Space (Ultrafilter ℕ)) (T1Space (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)) : T0Space (Ultrafilter ℕ))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic18 (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (SecondCountableTopology (Ultrafilter ℕ)) (T0Space (Ultrafilter ℕ)) (fun _ _ h3 ↦ («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h3 := h3) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact2 fact3 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(SecondCountableTopology (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (SecondCountableTopology (sp0)) ↔ (SecondCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (Ultrafilter ℕ)))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Finite (sp0)) :=
  propLogic2 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : CompactSpace (OnePoint (ℕ)) :=
  propLogic20 _ ((«conditional_rule.one-point-compactification-compact» (X := (ℕ)) : ((CompactSpace (OnePoint (ℕ))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : CompactSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (CompactSpace (sp0)) ↔ (CompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (Ultrafilter ℕ)))) fact8 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(SeqCompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (Ultrafilter ℕ)))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(Countable (sp0)) :=
  propLogic22 (CompactSpace (sp0)) (Countable (sp0)) (SeqCompactSpace (sp0)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp0)) : SeqCompactSpace (sp0))) fact10 fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic1 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact3 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : Countable ℕ :=
  have h28 : Countable ℕ := inferInstance
  let : Countable ℕ := h28
  (by
    let X := ℕ
    let h_countable := h28
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 (Countable ℕ) (TopologicalSpace.SeparableSpace ℕ) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (ℕ)) : TopologicalSpace.SeparableSpace ℕ)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (ℕ)) : (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ↔ (TopologicalSpace.SeparableSpace ℕ))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (ℕ)) : TopologicalSpace.MetrizableSpace ℕ)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : T2Space ℕ :=
  propLogic4 (TopologicalSpace.MetrizableSpace ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (ℕ)) : T2Space ℕ)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (WeaklyLocallyCompactSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)) : WeaklyLocallyCompactSpace ℕ)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : RegularSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ _ ((«conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)) : ((T1Space ℕ) → (RegularSpace (OnePoint (ℕ))) → (T2Space ℕ)) ∧ ((T1Space ℕ) → (RegularSpace (OnePoint (ℕ))) → (WeaklyLocallyCompactSpace ℕ)) ∧ ((T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (RegularSpace (OnePoint (ℕ)))))) fact21 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic12 (RegularSpace (OnePoint (ℕ))) (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (OnePoint (ℕ))) : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)))) fact18 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : RegularSpace (Ultrafilter ℕ) :=
  propLogic11 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact0 fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic12 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact25 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)))) fact24 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic0 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic2 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)))) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)))) fact18 fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic13 (∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace ℕ) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)) : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic23 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)) : (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic13 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic21 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact36 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic3 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact9 fact0 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic2 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic2 (FirstCountableTopology (Ultrafilter ℕ)) (FrechetUrysohnSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Ultrafilter ℕ)) : FrechetUrysohnSpace (Ultrafilter ℕ))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(FirstCountableTopology (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FirstCountableTopology (Ultrafilter ℕ)))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (Ultrafilter ℕ)))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic2 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : CountablyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 (CompactSpace (OnePoint (ℕ))) (CountablyCompactSpace (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (ℕ))) : CountablyCompactSpace (OnePoint (ℕ)))) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : CountablyCompactSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace (OnePoint (ℕ))) ∧ (CountablyCompactSpace (Ultrafilter ℕ)))) fact45 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(SequentialSpace (sp0)) :=
  propLogic5 (CountablyCompactSpace (sp0)) (SequentialSpace (sp0)) (SeqCompactSpace (sp0)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (sp0)) : SeqCompactSpace (sp0))) fact47 fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic4 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic0 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic0 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic6 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact50 fact9 fact0 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic7 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : FirstCountableTopology ℕ :=
  propLogic13 (FirstCountableTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (ℕ)) : FirstCountableTopology ℕ)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic25 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)) : ((FirstCountableTopology ℕ) → (SeqCompactSpace (OnePoint (ℕ)))))) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : T1Space ℕ :=
  propLogic13 (T1Space ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (ℕ)) : T1Space ℕ)) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : T1Space (OnePoint (ℕ)) :=
  propLogic23 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (ℕ)) : (T1Space (OnePoint (ℕ))) ↔ (T1Space ℕ))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(Finite ℕ) :=
  have h111 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h111
  (by
    let X := ℕ
    let h_infinite := h111
    exact (Infinite.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(CompactSpace ℕ) :=
  propLogic26 (CompactSpace ℕ) (DiscreteTopology ℕ) (Finite ℕ) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (ℕ)) : Finite ℕ)) fact19 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic27 _ _ ((«conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)) : ((DiscreteTopology (OnePoint (ℕ))) → (CompactSpace ℕ)))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic10 (AlexandrovDiscrete (OnePoint (ℕ))) (DiscreteTopology (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))) : DiscreteTopology (OnePoint (ℕ)))) fact59 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic0 (AlexandrovDiscrete (OnePoint (ℕ))) (Finite (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.finite-implies-alexandrov» (X := (OnePoint (ℕ))) : AlexandrovDiscrete (OnePoint (ℕ)))) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic28 (Finite (OnePoint (ℕ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) (SeqCompactSpace (OnePoint (ℕ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)))) fact57 fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) ∨ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (PerfectlyNormalSpace (Ultrafilter ℕ)))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic9 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact0 fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (Ultrafilter ℕ)))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)))) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ZeroDimensionalSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)) : ZeroDimensionalSpace ℕ)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)) : ((ZeroDimensionalSpace ℕ) → (WeaklyLocallyCompactSpace ℕ) → (ZeroDimensionalSpace (OnePoint (ℕ)))))) fact76 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic15 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact49 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic13 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic16 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact0 fact79 fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ZeroDimensionalSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)))) fact77 fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : T2Space (OnePoint (ℕ)) :=
  propLogic32 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (ℕ)) : ((T2Space (OnePoint (ℕ))) → (T2Space ℕ)) ∧ ((T2Space (OnePoint (ℕ))) → (WeaklyLocallyCompactSpace ℕ)) ∧ ((T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (T2Space (OnePoint (ℕ)))))) fact21 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : PerfectlyNormalSpace ℕ :=
  propLogic4 (TopologicalSpace.MetrizableSpace ℕ) (PerfectlyNormalSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ)) : PerfectlyNormalSpace ℕ)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : CompletelyNormalSpace ℕ :=
  propLogic13 (CompletelyNormalSpace ℕ) (PerfectlyNormalSpace ℕ) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ)) : CompletelyNormalSpace ℕ)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)) : ((CompletelyNormalSpace ℕ) → (T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (CompletelyNormalSpace (OnePoint (ℕ)))))) fact84 fact21 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic34 (CompletelyNormalSpace (OnePoint (ℕ))) (TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint (ℕ))) : ¬(CompletelyNormalSpace (OnePoint (ℕ))))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic35 (CompactSpace (OnePoint (ℕ))) (TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) (TopologyByExample.FSpace (OnePoint (ℕ))) (Finite (OnePoint (ℕ))) (T2Space (OnePoint (ℕ))) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4) : TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) fact8 fact82 fact64 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic2 (ExtremallyDisconnected (OnePoint (ℕ))) (TopologyByExample.FSpace (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (OnePoint (ℕ))) : TopologyByExample.FSpace (OnePoint (ℕ)))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected (OnePoint (ℕ))) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h165 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h164 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h165 fact71
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic14 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact49 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic8 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic17 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact52 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.DyadicSpace (Ultrafilter ℕ)))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic5 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact37 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact25 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (TopologyByExample.ScatteredSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (ℕ)) : TopologyByExample.ScatteredSpace ℕ)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (ℕ)) : (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ↔ (TopologyByExample.ScatteredSpace ℕ))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (TotallyDisconnectedSpace (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))) : TotallyDisconnectedSpace (OnePoint (ℕ)))) fact101 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : TotallyDisconnectedSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (TotallyDisconnectedSpace (sp0)) ↔ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (Ultrafilter ℕ)))) fact102 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(DiscreteTopology (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (OnePoint (ℕ))) ∧ (DiscreteTopology (Ultrafilter ℕ)))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(PreconnectedSpace (sp0)) :=
  propLogic10 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TotallyDisconnectedSpace (sp0)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)) : DiscreteTopology (sp0))) fact103 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : T2Space (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint (ℕ))) (Y := (Ultrafilter ℕ)) : (T2Space (sp0)) ↔ (T2Space (OnePoint (ℕ))) ∧ (T2Space (Ultrafilter ℕ)))) fact82 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(Countable Circle) :=
  propLogic5 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact108 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : CountablyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : SecondCountableTopology Circle :=
  propLogic14 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact112 fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : T2Space Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : T1Space Circle :=
  propLogic13 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : T0Space Circle :=
  propLogic13 (T0Space Circle) (T1Space Circle) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (Circle)) : T0Space Circle)) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk Circle ≤ Cardinal.continuum) (SecondCountableTopology Circle) (T0Space Circle) (fun _ _ ↦ («conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact115 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologicalSpace.SeparableSpace Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : TopologyByExample.DyadicSpace Circle :=
  propLogic14 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact111 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic13 (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace Circle) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (Circle)) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : FirstCountableTopology Circle :=
  propLogic13 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : FrechetUrysohnSpace Circle :=
  propLogic4 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : SequentialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic13 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic13 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : TopologyByExample.RadialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : SeqCompactSpace Circle :=
  propLogic12 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact126 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic37 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact122 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : PerfectlyNormalSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : CompletelyNormalSpace Circle :=
  propLogic13 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic34 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic13 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(DiscreteTopology Circle) :=
  propLogic5 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact111 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic38 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact136 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : PreconnectedSpace Circle :=
  propLogic13 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(PreirreducibleSpace Circle) :=
  propLogic10 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact116 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(IndiscreteTopology Circle) :=
  propLogic0 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic39 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact140 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(ExtremallyDisconnected Circle) :=
  propLogic5 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact140 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : RegularSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : CompletelyRegularSpace Circle :=
  propLogic11 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact145 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic40 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact147 fact116 fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic14 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact111 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic13 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact150
-- 0001011000000110000010000000: sum(one-point-compactification(discrete-naturals), stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)))) := ⟨fact7, fact13, fact15, fact29, fact33, fact34, fact38, fact42, fact44, fact48, fact55, fact43, fact12, fact66, fact67, fact68, fact70, fact71, fact73, fact75, fact81, fact89, fact90, fact91, fact95, fact97, fact99, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact7) (dec_false fact13) (dec_false fact15) (dec_true fact29) (dec_false fact33) (dec_true fact34) (dec_true fact38) (dec_false fact42) (dec_false fact44) (dec_false fact48) (dec_false fact55) (dec_false fact43) (dec_false fact12) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_true fact81) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact10, fact106⟩, realises9⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨fact107, fact110, fact119, fact120, fact113, fact121, fact123, fact124, fact125, fact126, fact128, fact129, fact130, fact131, fact134, fact132, fact135, fact133, fact127, fact138, fact143, fact144, fact148, fact149, fact122, fact150, fact151, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false fact107) (dec_false fact110) (dec_true fact119) (dec_true fact120) (dec_true fact113) (dec_true fact121) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_false fact134) (dec_true fact132) (dec_true fact135) (dec_true fact133) (dec_true fact127) (dec_false fact138) (dec_false fact143) (dec_false fact144) (dec_false fact148) (dec_false fact149) (dec_true fact122) (dec_true fact150) (dec_true fact151) (dec_true fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨fact111, fact116⟩, realises32⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
