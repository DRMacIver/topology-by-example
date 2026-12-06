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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (Circle) × (OnePoint TopologyByExample.LongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology (sp0)) :=
  have _h5 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Countable (sp0)) :=
  have _h13 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h14 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (Countable (sp0)) ↔ (Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8 fact9 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h19 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h20 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h23 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h24 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h31 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h32 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h35 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h38 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) fact8 fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(FirstCountableTopology (sp0)) :=
  have _h43 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic7 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact20 fact8 fact9 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact22 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8 fact9 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h55 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h56 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic0 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact27 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(SequentialSpace (sp0)) :=
  have _h64 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h65 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h70 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h71 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : TopologyByExample.ContainsBetaNat (sp0) :=
  have _h75 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h76 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic14 _ _ _ ((«conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp0))))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : T2Space (sp0) :=
  propLogic15 (T2Space (sp0)) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : T2Space (sp0))) fact9 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(SeqCompactSpace (sp0)) :=
  propLogic8 (TopologyByExample.ContainsBetaNat (sp0)) (SeqCompactSpace (sp0)) (T2Space (sp0)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)) : ¬(SeqCompactSpace (sp0)))) fact32 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic16 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic18 (CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact20 fact37 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  have _h88 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h89 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic19 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact38 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact27 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h94 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact9 fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h101 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h102 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h105 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h110 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h111 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact50 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact49 fact9 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h122 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h123 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h126 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h127 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact50 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h134 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((ExtremallyDisconnected (sp0)) → (ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h137 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h138 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic23 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := by
  have h142 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineHighWeightRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
  have h141 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) h142 fact43
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h143 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h144 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)))) fact8 fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h147 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h148 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact64 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact65 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h163 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h164 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h167 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h168 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : PreconnectedSpace (sp0) :=
  propLogic15 (PreconnectedSpace (sp0)) (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : PreconnectedSpace (sp0))) fact50 fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : CompactSpace (sp0) :=
  propLogic15 (CompactSpace (sp0)) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompactSpace (sp0))) fact8 fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(Finite (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Finite (sp1)) ↔ (Finite TopologyByExample.CompactSupercontinuumStar.Space) ∧ (Finite TopologyByExample.TodorcevicCorsonCompact.Space))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact85 fact82 fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact82 fact84 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact85 fact82 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact85 fact82 fact83 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(FirstCountableTopology (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : FrechetUrysohnSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact83 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : SequentialSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact101 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact104 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.RadialSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact84 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact101 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact102 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : SeqCompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact110 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact85 fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic31 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact101 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact115 fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space)))) fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact120 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ¬(Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)))) fact122 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact109 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact120 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact128 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : CompletelyNormalSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact121 fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact136 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact135 fact82 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35 (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Subsingleton TopologyByExample.CompactSupercontinuumStar.Space)) fact82 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact136 fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space))) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic36 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) fact85 fact82 fact78 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h306 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h305 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) h306 fact104 fact92
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)))) fact85 fact111 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact81 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(PreconnectedSpace (sp1)) :=
  have _h317 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h318 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((PreconnectedSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : CompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact85 fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : T2Space (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.CompactSupercontinuumStar.Space) ∧ (T2Space TopologyByExample.TodorcevicCorsonCompact.Space))) fact82 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (Countable TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum)) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Countable TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)) : Countable TopologyByExample.StoneCechRemainder)) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic41 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum)) fact158 fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) : PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) : ∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechRemainder) (FirstCountableTopology TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) fact169 fact170 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact169 fact170 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.StoneCechRemainder)) : TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechRemainder) (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)) : CountablyCompactSpace TopologyByExample.StoneCechRemainder)) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (SequentialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact175 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder)) fact177 fact169 fact170 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) fact170 fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h357 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h356 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) h357 fact164
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)) : ∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) fact163 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic0 (IndiscreteTopology TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic35 (PreconnectedSpace TopologyByExample.StoneCechRemainder) (IndiscreteTopology TopologyByExample.StoneCechRemainder) (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)) : IndiscreteTopology TopologyByExample.StoneCechRemainder)) fact185 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic2 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic2 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic41 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact193 fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : RegularSpace (Ultrafilter ℕ) :=
  propLogic15 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact199 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic30 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact198 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic6 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (CompactSpace (Ultrafilter ℕ)) (FirstCountableTopology (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) fact200 fact199 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic9 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact200 fact199 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic0 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic12 (CountablyCompactSpace (Ultrafilter ℕ)) (SequentialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact212 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic11 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic7 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact215 fact200 fact199 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic13 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic16 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact214 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic21 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact199 fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic2 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic42 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact214 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic17 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic43 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact199 fact224 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h417 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h416 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) h417 fact204
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic44 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact195 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic12 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact207 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact198 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic0 (DiscreteTopology (Ultrafilter ℕ)) (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)) : TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic35 (PreconnectedSpace (Ultrafilter ℕ)) (DiscreteTopology (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)) : DiscreteTopology (Ultrafilter ℕ))) fact224 fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic0 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.LongRay)) → (SecondCountableTopology TopologyByExample.LongRay)))) fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(SecondCountableTopology (sp3)) :=
  have _h436 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology (OnePoint TopologyByExample.LongRay))))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(Finite (sp3)) :=
  propLogic0 (Finite (sp3)) (SecondCountableTopology (sp3)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp3)) : SecondCountableTopology (sp3))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(Countable Circle) :=
  propLogic12 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact238 fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(Countable (sp3)) :=
  have _h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h445 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (Countable (sp3)) ↔ (Countable Circle) ∧ (Countable (OnePoint TopologyByExample.LongRay)))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact243 fact245 fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum)) fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) : (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum))) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp3) ≤ Cardinal.continuum) (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp3) ≤ Cardinal.continuum)) fact247 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact252 fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)) : ((CompactSpace (OnePoint TopologyByExample.LongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h473 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h472 : T2Space TopologyByExample.LongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h473 fact257
    exact h472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)) : ((T2Space (OnePoint TopologyByExample.LongRay)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (OnePoint TopologyByExample.LongRay))))) fact258 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
  propLogic49 (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.LongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay))) fact256 fact260 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp3)) (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : TopologyByExample.WeightAtMostContinuum (sp3))) fact255 fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) → (PerfectlyNormalSpace TopologyByExample.LongRay)))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h482 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h483 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic39 _ _ _ ((«conditional_rule.product-metrizable» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)))) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LongRay))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h488 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologicalSpace.SeparableSpace (sp3)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))))) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : T1Space TopologyByExample.LongRay :=
  propLogic17 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)) : T1Space TopologyByExample.LongRay)) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic17 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)) : CountablyCompactSpace TopologyByExample.LongRay)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic51 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (LindelofSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact273 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic52 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)) : ((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (LindelofSpace TopologyByExample.LongRay)))) fact271 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(FirstCountableTopology (sp3)) :=
  have _h504 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((FirstCountableTopology (sp3)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay))))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T1Space Circle :=
  propLogic17 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := by
  have h511 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
  have h510 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := propLogic53 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) h511 fact279 fact276
  exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact243 fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic54 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact281 fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic55 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((T1Space (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.RadialSpace (sp3)) → (TopologyByExample.CountablyTightSpace Circle)) ∧ ((T1Space Circle) → (TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.RadialSpace (sp3)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))))) fact278 fact280 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic0 (FrechetUrysohnSpace (sp3)) (TopologyByExample.RadialSpace (sp3)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)) : TopologyByExample.RadialSpace (sp3))) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(SequentialSpace (sp3)) :=
  have _h519 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h520 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((SequentialSpace (sp3)) → (SequentialSpace Circle)) ∧ ((SequentialSpace (sp3)) → (SequentialSpace (OnePoint TopologyByExample.LongRay))))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h523 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h524 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.CountablyTightSpace (sp3)) → (TopologyByExample.CountablyTightSpace Circle)) ∧ ((TopologyByExample.CountablyTightSpace (sp3)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))))) fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact289 fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)) : ((FirstCountableTopology TopologyByExample.LongRay) → (SeqCompactSpace (OnePoint TopologyByExample.LongRay))))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : SeqCompactSpace (sp3) :=
  propLogic15 (SeqCompactSpace (sp3)) (SeqCompactSpace Circle) (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : SeqCompactSpace (sp3))) fact290 fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h537 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h538 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay))))) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : T2Space (sp3) :=
  propLogic15 (T2Space (sp3)) (T2Space Circle) (T2Space (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : T2Space (sp3))) fact245 fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp3)) (SeqCompactSpace (sp3)) (T2Space (sp3)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)) : ¬(SeqCompactSpace (sp3)))) fact295 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h545 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (sp3)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic51 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact273 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) → (ParacompactSpace TopologyByExample.LongRay)))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h552 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h553 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace Circle)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact243 fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic58 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((T1Space (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (CompletelyNormalSpace (sp3)) → (PerfectlyNormalSpace Circle) ∨ (DiscreteTopology (OnePoint TopologyByExample.LongRay))) ∧ ((T1Space Circle) → (FirstCountableTopology Circle) → (CompletelyNormalSpace (sp3)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) ∨ (DiscreteTopology Circle)))) fact264 fact278 fact246 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h564 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h565 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace Circle)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic31 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact306 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h570 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h571 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)))) fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(PreirreducibleSpace Circle) :=
  propLogic35 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact245 fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(IndiscreteTopology Circle) :=
  propLogic2 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic5 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact310 fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h584 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h585 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact310 fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h590 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((ExtremallyDisconnected (sp3)) → (ExtremallyDisconnected Circle)))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact317 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic59 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact319 fact245 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h601 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h602 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace Circle)) ∧ ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h605 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h606 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((CompactSpace Circle) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder)))) fact243 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.LongRay)) : ∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h611 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h612 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic39 _ _ _ ((«conditional_rule.product-dyadic» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)))) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (SequentialSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.LongRay)) : SequentialSpace (OnePoint TopologyByExample.LongRay))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.LongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.LongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h621 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h622 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic39 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)))) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h625 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h626 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic39 _ _ _ ((«conditional_rule.product-corson-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)) : PreconnectedSpace TopologyByExample.LongRay)) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic60 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)) : ((PreconnectedSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.LongRay))))) fact274 fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : PreconnectedSpace (sp3) :=
  propLogic15 (PreconnectedSpace (sp3)) (PreconnectedSpace Circle) (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : PreconnectedSpace (sp3))) fact310 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : CompactSpace (sp3) :=
  propLogic15 (CompactSpace (sp3)) (CompactSpace Circle) (CompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : CompactSpace (sp3))) fact243 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(Finite (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (Finite (sp2)) ↔ (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (Finite TopologyByExample.DoubleArrow))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum)) fact345 fact346 fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic29 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact348 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space)) fact345 fact346 fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h665 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h664 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h665 fact353
    exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic49 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact354 fact356 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow))) fact352 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact345 fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow))) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : FirstCountableTopology (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow))) fact347 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : FrechetUrysohnSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow))) fact365 fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : SequentialSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.DoubleArrow))) fact368 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h698 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h697 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h698 fact353
    exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h699 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h696 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h699 fact372 fact373
    exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow))) fact371 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : TopologyByExample.RadialSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow))) fact377 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic61 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact377 fact345 fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h714 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h711 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic30 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h714 fact372 fact381
    exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : SeqCompactSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow))) fact380 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic25 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space)) fact380 fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow)))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact386 fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic34 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)))) fact388 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact392 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h740 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h739 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic62 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h740 fact354 fact372 fact363
    exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow))) fact386 fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h744 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h743 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic17 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h744 fact372
    exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : CompletelyNormalSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow))) fact387 fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow))) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic63 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) fact345 fact346 fact347 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic43 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact356 fact406 fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ZeroDimensionalSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow))) fact405 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic51 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) fact380 fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact346 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (ExtremallyDisconnected TopologyByExample.DoubleArrow))) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space))) fact413 fact346 fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.FSpace TopologyByExample.DoubleArrow))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)))) fact345 fact354 fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact373 fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact419 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact373 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (T1Space TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (T0Space TopologyByExample.AlexandroffDuplicateCantor.Space) (T1Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic64 (T0Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact405 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : TotallyDisconnectedSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TotallyDisconnectedSpace (sp2)) ↔ (TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TotallyDisconnectedSpace TopologyByExample.DoubleArrow))) fact429 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(DiscreteTopology (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (DiscreteTopology (sp2)) ↔ (DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (DiscreteTopology TopologyByExample.DoubleArrow))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(PreconnectedSpace (sp2)) :=
  propLogic35 (PreconnectedSpace (sp2)) (DiscreteTopology (sp2)) (TotallyDisconnectedSpace (sp2)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)) : DiscreteTopology (sp2))) fact430 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : CompactSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompactSpace TopologyByExample.DoubleArrow))) fact345 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : T2Space (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (T2Space TopologyByExample.DoubleArrow))) fact346 fact356
-- 0000000000000010000000000001: product(beta-half-line-high-weight-remainder, beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact3, fact7, fact11, fact12, fact15, fact16, fact17, fact19, fact26, fact29, fact31, fact25, fact35, fact40, fact32, fact42, fact45, fact46, fact48, fact54, fact55, fact58, fact60, fact62, fact63, fact70, fact71, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  Core.mk_realises 134234112 (dec_false fact3) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact26) (dec_false fact29) (dec_false fact31) (dec_false fact25) (dec_false fact35) (dec_false fact40) (dec_true fact32) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact70) (dec_false fact71) (dec_true fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact75, fact34⟩, realises1⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact79, fact89, fact90, fact91, fact94, fact88, fact96, fact97, fact100, fact103, fact106, fact108, fact114, fact119, fact125, fact127, fact129, fact132, fact134, fact140, fact141, fact145, fact147, fact149, fact151, fact153, fact154, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false fact79) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact94) (dec_false fact88) (dec_false fact96) (dec_false fact97) (dec_true fact100) (dec_true fact103) (dec_true fact106) (dec_true fact108) (dec_true fact114) (dec_true fact119) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_true fact132) (dec_false fact134) (dec_false fact140) (dec_false fact141) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_true fact154) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact156, fact157⟩, realises39⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨fact160, fact159, fact162, fact163, fact166, fact168, fact167, fact171, fact174, fact176, fact179, fact173, fact172, fact181, fact178, fact165, fact182, fact164, fact183, fact184, fact185, fact186, fact177, fact187, fact188, fact190, fact189, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false fact160) (dec_false fact159) (dec_false fact162) (dec_true fact163) (dec_false fact166) (dec_false fact168) (dec_false fact167) (dec_false fact171) (dec_false fact174) (dec_false fact176) (dec_false fact179) (dec_false fact173) (dec_false fact172) (dec_false fact181) (dec_true fact178) (dec_false fact165) (dec_false fact182) (dec_false fact164) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_true fact177) (dec_false fact187) (dec_false fact188) (dec_false fact190) (dec_false fact189) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨fact169, fact170⟩, realises56⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact195, fact194, fact197, fact203, fact206, fact198, fact207, fact208, fact211, fact213, fact217, fact210, fact209, fact219, fact216, fact205, fact220, fact204, fact221, fact222, fact225, fact214, fact215, fact226, fact227, fact228, fact229, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact195) (dec_false fact194) (dec_false fact197) (dec_true fact203) (dec_false fact206) (dec_true fact198) (dec_true fact207) (dec_false fact208) (dec_false fact211) (dec_false fact213) (dec_false fact217) (dec_false fact210) (dec_false fact209) (dec_false fact219) (dec_true fact216) (dec_false fact205) (dec_false fact220) (dec_false fact204) (dec_false fact221) (dec_false fact222) (dec_true fact225) (dec_true fact214) (dec_true fact215) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact200, fact199⟩, realises61⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact237, fact242, fact251, fact262, fact266, fact268, fact270, fact277, fact284, fact286, fact287, fact283, fact293, fact294, fact296, fact297, fact300, fact302, fact305, fact308, fact314, fact316, fact321, fact323, fact325, fact329, fact330, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact237) (dec_false fact242) (dec_true fact251) (dec_true fact262) (dec_false fact266) (dec_false fact268) (dec_false fact270) (dec_false fact277) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact283) (dec_true fact293) (dec_true fact294) (dec_false fact296) (dec_false fact297) (dec_false fact300) (dec_false fact302) (dec_false fact305) (dec_false fact308) (dec_false fact314) (dec_false fact316) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact329) (dec_false fact330) (dec_true fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact335, fact295⟩, realises68⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact340, fact342, fact351, fact358, fact361, fact341, fact362, fact364, fact367, fact370, fact376, fact379, fact383, fact385, fact390, fact395, fact397, fact399, fact401, fact404, fact409, fact412, fact415, fact417, fact418, fact423, fact425, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false fact340) (dec_false fact342) (dec_true fact351) (dec_true fact358) (dec_false fact361) (dec_false fact341) (dec_false fact362) (dec_true fact364) (dec_true fact367) (dec_true fact370) (dec_true fact376) (dec_true fact379) (dec_true fact383) (dec_true fact385) (dec_false fact390) (dec_false fact395) (dec_true fact397) (dec_true fact399) (dec_false fact401) (dec_false fact404) (dec_true fact409) (dec_false fact412) (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact423) (dec_false fact425) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact434, fact435⟩, realises117⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
