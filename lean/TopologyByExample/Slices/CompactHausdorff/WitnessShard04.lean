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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.RealCardinalities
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology (sp2)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact8 fact9 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) fact8 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)) : Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) fact8 fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(FirstCountableTopology (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact19 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)) fact20 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((FrechetUrysohnSpace (sp2)) → (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (Finite TopologyByExample.StoneCechUncountable.Space) (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : SecondCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic134 (Finite TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) fact25 fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (SequentialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact24 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(SequentialSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.StoneCechUncountable.Space))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (Finite TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)) fact30 fact8 fact9 fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic109 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((CompactSpace TopologyByExample.StoneCechUncountable.Space) → (T2Space TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((CompactSpace TopologyByExample.StoneCechUncountable.Space) → (T2Space TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)))) fact8 fact9 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)))) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(SeqCompactSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h64 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp2)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.ContainsBetaNat (sp2)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact24 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : T2Space (sp2) :=
  propLogic11 (T2Space TopologyByExample.StoneCechUncountable.Space) (T2Space (sp2)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) : T2Space (sp2))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((CompletelyNormalSpace (sp2)) → (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic21 (CompletelyNormalSpace (sp2)) (TopologyByExample.HereditarilyParacompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)) : CompletelyNormalSpace (sp2))) fact40 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h85 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.ScatteredSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h88 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((ZeroDimensionalSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h92 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.FSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic0 (ExtremallyDisconnected (sp2)) (TopologyByExample.FSpace (sp2)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)) : TopologyByExample.FSpace (sp2))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (Finite TopologyByExample.StoneCechUncountable.Space)))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic2 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp2)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) : FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp2)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : PreconnectedSpace (sp2) :=
  propLogic17 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp2)) : PreconnectedSpace (sp2))) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : CompactSpace (sp2) :=
  have _h112 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CompactSpace (sp2)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CompactSpace (sp2))) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(Finite (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (Finite (sp1)) ↔ (Finite TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (Finite TopologyByExample.Helly.Space))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h125 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h124 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic79 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h125 fact64 fact63 fact65
  exact h124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h126 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h123 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic53 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h126 fact63 fact66
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h133 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h132 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h133 fact63
    exact h132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact64 fact71 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space))) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(FirstCountableTopology (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FirstCountableTopology TopologyByExample.Helly.Space))) fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h150 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h149 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic53 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h150 fact63 fact66
  exact h149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space))) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(SequentialSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h160 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h159 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h160 fact63
    exact h159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : TopologyByExample.RadialSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space))) fact85 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic62 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact64 fact71 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact92 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : SeqCompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space))) fact91 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact91 fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h183 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h182 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h183 fact63
    exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)))) fact100 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact105 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (PerfectlyNormalSpace TopologyByExample.Helly.Space))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompletelyNormalSpace TopologyByExample.Helly.Space))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic63 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)) : Countable TopologyByExample.Helly.Space)) fact93 fact113 fact86 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space)) fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)) : LocallyConnectedSpace TopologyByExample.Helly.Space)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact120 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic36 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact64 fact71 fact61 fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ExtremallyDisconnected TopologyByExample.Helly.Space))) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.FSpace TopologyByExample.Helly.Space))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h230 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h229 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h230 fact109
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic135 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) fact64 fact93 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact99 fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h239 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h238 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic75 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h239 fact63 fact75
  exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(PreconnectedSpace (sp1)) :=
  have _h245 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h246 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : ((PreconnectedSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : CompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompactSpace TopologyByExample.Helly.Space))) fact64 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : T2Space (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (T2Space TopologyByExample.Helly.Space))) fact71 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Finite (sp3)) ↔ (Finite TopologyByExample.DoubleArrow) ∧ (Finite TopologyByExample.FortTwoToC.Space))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact147 fact144 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact144 fact146 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact155 fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact147 fact144 fact145 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact147 fact144 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(FirstCountableTopology (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FirstCountableTopology TopologyByExample.FortTwoToC.Space))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : FrechetUrysohnSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space))) fact163 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : SequentialSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space))) fact165 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h304 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h303 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h304 fact168
    exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h305 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h302 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h305 fact169 fact155
    exact h302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space))) fact171 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : TopologyByExample.RadialSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space))) fact174 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h318 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h317 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h318 fact168
    exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h320 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h315 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic30 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h320 fact169 fact177
    exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic62 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact147 fact144 fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : SeqCompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact178 fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : T1Space TopologyByExample.DoubleArrow :=
  propLogic17 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic31 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact165 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow)) fact184 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic34 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact192 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)))) fact191 fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact196 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h354 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h353 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic62 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h354 fact176 fact169 fact162
    exact h353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space))) fact199 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h358 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h357 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic17 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h358 fact169
    exact h357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : CompletelyNormalSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact201 fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic31 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)) : Countable TopologyByExample.DoubleArrow)) fact205 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic43 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact183 fact209 fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact212 fact144 fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ZeroDimensionalSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space))) fact211 fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic36 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) fact176 fact183 fact140 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.FSpace TopologyByExample.DoubleArrow)) fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.DoubleArrow) ∧ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space))) fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h390 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h389 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h390 fact172 fact160
  exact h389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic135 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact176 fact147 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact162 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact223 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact155 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic17 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic42 (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T1Space TopologyByExample.FortTwoToC.Space) (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space)) fact179 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : TotallyDisconnectedSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TotallyDisconnectedSpace (sp3)) ↔ (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) ∧ (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space))) fact209 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(DiscreteTopology (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (DiscreteTopology (sp3)) ↔ (DiscreteTopology TopologyByExample.DoubleArrow) ∧ (DiscreteTopology TopologyByExample.FortTwoToC.Space))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(PreconnectedSpace (sp3)) :=
  propLogic35 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TotallyDisconnectedSpace (sp3)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)) : DiscreteTopology (sp3))) fact230 fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : CompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space))) fact176 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : T2Space (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.FortTwoToC.Space))) fact183 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic17 (T1Space TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : T1Space TopologyByExample.BetaNatIdentifiedPair.Space)) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic21 (TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) (Finite TopologyByExample.BetaNatIdentifiedPair.Space) (T1Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact236 fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact240 fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic92 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (Countable TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact239 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic11 (CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic30 (RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space)) fact244 fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) fact239 fact235 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic136 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) fact239 fact235 fact252 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact255 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact239 fact235 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact235 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic79 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact239 fact235 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h465 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h464 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) h465 fact249
  exact h464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic44 (TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) (Finite TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) fact238 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact252 fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) (IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space)) fact245 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (Finite (sp0)) ↔ (Finite TopologyByExample.DoubleArrow) ∧ (Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h486 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h486
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h486
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact272 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h489 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2) : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum)) fact280 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum))) fact190 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic49 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact176 fact183 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : Finite Bool :=
  have h509 : Finite Bool := inferInstance
  let : Finite Bool := h509
  (by
    let X := Bool
    let h_finite := h509
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic49 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact290 fact291 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact289 fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact285 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact271 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h525 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h530 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(FirstCountableTopology (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact301 fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact306 fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : FrechetUrysohnSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (FrechetUrysohnSpace (sp0)) ↔ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact163 fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : CompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : T2Space (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : FirstCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic119 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact290 fact291 fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic130 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) → (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) → (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))))) fact310 fact312 fact314 fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : SequentialSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (SequentialSpace (sp0)) ↔ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact165 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : SecondCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))))) fact310 fact312 fact322 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact171 fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.RadialSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact174 fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : SeqCompactSpace Bool :=
  propLogic42 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact301 fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : SeqCompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact330 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : SeqCompactSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact178 fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∨ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact312 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic57 (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : ¬(SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact335 fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) ∨ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))))) fact191 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact338 fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h609 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : T1Space (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(Subsingleton Bool) :=
  have h621 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h621
  (by
    let X := Bool
    let h_nontrivial := h621
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic95 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic100 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (ℕ → Bool))))) fact339 fact343 fact314 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic21 (CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact335 fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h632 : Nonempty (ℕ → Bool) := inferInstance
  have _h633 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact355 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ZeroDimensionalSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact211 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.DoubleArrow) ∧ (ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact310 fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h656 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h655 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic120 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h656 fact290 fact315 fact273
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h657 : Nonempty (ℕ → Bool) := inferInstance
  have _h658 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)))) fact290 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)))) fact176 fact361 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.ScatteredSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Bool)) : TopologyByExample.ScatteredSpace Bool)) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : T0Space Bool :=
  propLogic11 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (Bool)) : T0Space Bool)) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TotallySeparatedSpace Bool :=
  propLogic64 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)) : TotallySeparatedSpace Bool)) fact354 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : TotallyDisconnectedSpace Bool :=
  propLogic17 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)) : TotallyDisconnectedSpace Bool)) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (Bool)) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h683 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h683
  have h684 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h683
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h684
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h683
    let h_infinite := h684
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) : T1Space (OnePoint (WithDiscreteTopology ℝ)))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic42 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) fact374 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic97 (TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) fact372 fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TotallyDisconnectedSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (TotallyDisconnectedSpace (sp0)) ↔ (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact209 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(DiscreteTopology (sp0)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology TopologyByExample.DoubleArrow) ∧ (DiscreteTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(PreconnectedSpace (sp0)) :=
  propLogic35 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TotallyDisconnectedSpace (sp0)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)) : DiscreteTopology (sp0))) fact378 fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : CompactSpace (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact176 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : T2Space (sp0) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.DoubleArrow) ∧ (T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) fact183 fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(SecondCountableTopology (sp4)) :=
  have _h702 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(Finite (sp4)) :=
  propLogic0 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(Countable (sp4)) :=
  have _h706 : Nonempty (ℕ → Bool) := inferInstance
  have _h707 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Countable (sp4)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.TodorcevicCorsonCompact.Space))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk (sp4) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp4) ≤ Cardinal.continuum)) fact280 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space)) fact392 fact393 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp4)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.WeightAtMostContinuum (sp4))) fact289 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h722 : Nonempty (ℕ → Bool) := inferInstance
  have _h723 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h728 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologicalSpace.SeparableSpace (sp4)) → (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h731 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(FirstCountableTopology (sp4)) :=
  have _h734 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((FirstCountableTopology (sp4)) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic97 (TopologyByExample.CorsonCompactSpace (sp4)) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CorsonCompactSpace (sp4))) fact306 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : FrechetUrysohnSpace (sp4) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : SequentialSpace (sp4) :=
  propLogic130 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) → (SequentialSpace (sp4))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (SequentialSpace (sp4))))) fact310 fact312 fact314 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4))) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4))))) fact310 fact312 fact322 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : TopologyByExample.RadialSpace (sp4) :=
  propLogic11 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact406 fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : SeqCompactSpace (sp4) :=
  propLogic97 (SeqCompactSpace (sp4)) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace (sp4))) fact330 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact330 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h763 : Nonempty (ℕ → Bool) := inferInstance
  have _h764 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space)))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : T2Space (sp4) :=
  propLogic97 (T2Space (sp4)) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space (sp4))) fact312 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp4)) (SeqCompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)) : ¬(SeqCompactSpace (sp4)))) fact417 fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact411 fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h773 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((PerfectlyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((T1Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (DiscreteTopology (ℕ → Bool))))) fact419 fact343 fact314 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic21 (CompletelyNormalSpace (sp4)) (TopologyByExample.HereditarilyParacompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)) : CompletelyNormalSpace (sp4))) fact417 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h782 : Nonempty (ℕ → Bool) := inferInstance
  have _h783 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic95 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h788 : Nonempty (ℕ → Bool) := inferInstance
  have _h789 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ZeroDimensionalSpace (sp4) :=
  propLogic97 (ZeroDimensionalSpace (sp4)) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ZeroDimensionalSpace (sp4))) fact355 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic51 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact330 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic35 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact312 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h798 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((ExtremallyDisconnected (sp4)) → (ExtremallyDisconnected (ℕ → Bool))))) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic59 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact433 fact312 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h807 : Nonempty (ℕ → Bool) := inferInstance
  have _h808 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h812 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h811 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic92 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) h812 fact391 fact396
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h813 : Nonempty (ℕ → Bool) := inferInstance
  have _h814 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)))) fact392 fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h819 : Nonempty (ℕ → Bool) := inferInstance
  have _h820 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h823 : Nonempty (ℕ → Bool) := inferInstance
  have _h824 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(PreconnectedSpace Bool) :=
  propLogic103 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact302 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic66 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(PreconnectedSpace (sp4)) :=
  have _h831 : Nonempty (ℕ → Bool) := inferInstance
  have _h832 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (PreconnectedSpace (sp4)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : CompactSpace (sp4) :=
  propLogic97 (CompactSpace (sp4)) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace (sp4))) fact310 fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(SecondCountableTopology (sp5)) :=
  have _h840 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology TopologyByExample.Helly.Space)))) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(Countable (sp5)) :=
  have _h844 : Nonempty (ℕ → Bool) := inferInstance
  have _h845 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (Countable (sp5)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.Helly.Space))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk (sp5) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp5) ≤ Cardinal.continuum)) fact280 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact93 fact113 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp5)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : TopologyByExample.WeightAtMostContinuum (sp5))) fact289 fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h856 : Nonempty (ℕ → Bool) := inferInstance
  have _h857 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologicalSpace.SeparableSpace Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic97 (TopologicalSpace.SeparableSpace (sp5)) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : TopologicalSpace.SeparableSpace (sp5))) fact456 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)) : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : FirstCountableTopology (sp5) :=
  propLogic97 (FirstCountableTopology (sp5)) (FirstCountableTopology TopologyByExample.Helly.Space) (FirstCountableTopology (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : FirstCountableTopology (sp5))) fact314 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : FrechetUrysohnSpace (sp5) :=
  propLogic11 (FirstCountableTopology (sp5)) (FrechetUrysohnSpace (sp5)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp5)) : FrechetUrysohnSpace (sp5))) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : SequentialSpace (sp5) :=
  propLogic130 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (FirstCountableTopology TopologyByExample.Helly.Space) → (SequentialSpace (sp5))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.Helly.Space) → (SequentialSpace (sp5))))) fact310 fact312 fact314 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (sp5))))) fact310 fact312 fact322 fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : TopologyByExample.RadialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : SeqCompactSpace (sp5) :=
  propLogic97 (SeqCompactSpace (sp5)) (SeqCompactSpace TopologyByExample.Helly.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : SeqCompactSpace (sp5))) fact330 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h882 : Nonempty (ℕ → Bool) := inferInstance
  have _h883 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : T2Space (sp5) :=
  propLogic97 (T2Space (sp5)) (T2Space TopologyByExample.Helly.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : T2Space (sp5))) fact312 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact468 fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h890 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace TopologyByExample.Helly.Space)))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact113 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h895 : Nonempty (ℕ → Bool) := inferInstance
  have _h896 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp5)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp5)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)))) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h899 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((CompletelyNormalSpace (sp5)) → (CompletelyNormalSpace TopologyByExample.Helly.Space)))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h902 : Nonempty (ℕ → Bool) := inferInstance
  have _h903 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h906 : Nonempty (ℕ → Bool) := inferInstance
  have _h907 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h910 : Nonempty (ℕ → Bool) := inferInstance
  have _h911 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h914 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected (ℕ → Bool))))) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h917 : Nonempty (ℕ → Bool) := inferInstance
  have _h918 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h921 : Nonempty (ℕ → Bool) := inferInstance
  have _h922 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) fact93 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact86 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h927 : Nonempty (ℕ → Bool) := inferInstance
  have _h928 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact482 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h935 : Nonempty (ℕ → Bool) := inferInstance
  have _h936 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact457 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h941 : Nonempty (ℕ → Bool) := inferInstance
  have _h942 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(PreconnectedSpace (sp5)) :=
  have _h945 : Nonempty (ℕ → Bool) := inferInstance
  have _h946 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : CompactSpace (sp5) :=
  propLogic97 (CompactSpace (sp5)) (CompactSpace TopologyByExample.Helly.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) : CompactSpace (sp5))) fact310 fact93
-- 0000000000000110000000000001: uniform-cone(stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) := ⟨fact3, fact7, fact11, fact12, fact15, fact6, fact16, fact18, fact23, fact29, fact33, fact34, fact35, fact36, fact37, fact39, fact43, fact42, fact45, fact46, fact47, fact49, fact48, fact50, fact51, fact54, fact55, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  Core.mk_realises 134242304 (dec_false fact3) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_false fact15) (dec_false fact6) (dec_false fact16) (dec_false fact18) (dec_false fact23) (dec_false fact29) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_true fact37) (dec_false fact39) (dec_false fact43) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact54) (dec_false fact55) (dec_true fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact58, fact40⟩, realises8⟩
-- 0000000000011100000000000000: sum(closed-ordinal-c-plus, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact62, fact70, fact73, fact74, fact76, fact69, fact77, fact78, fact82, fact83, fact84, fact89, fact96, fact98, fact104, fact107, fact108, fact110, fact112, fact117, fact123, fact126, fact127, fact129, fact131, fact134, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact62) (dec_false fact70) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact69) (dec_false fact77) (dec_false fact78) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact89) (dec_true fact96) (dec_true fact98) (dec_false fact104) (dec_false fact107) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact117) (dec_false fact123) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact135) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact137, fact138⟩, realises14⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact141, fact152, fact153, fact154, fact157, fact151, fact159, fact161, fact164, fact167, fact173, fact175, fact181, fact188, fact195, fact198, fact200, fact202, fact204, fact208, fact214, fact217, fact218, fact220, fact222, fact225, fact227, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false fact141) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157) (dec_false fact151) (dec_false fact159) (dec_false fact161) (dec_true fact164) (dec_true fact167) (dec_true fact173) (dec_true fact175) (dec_true fact181) (dec_true fact188) (dec_false fact195) (dec_false fact198) (dec_true fact200) (dec_true fact202) (dec_false fact204) (dec_false fact208) (dec_true fact214) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact225) (dec_false fact227) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact233, fact234⟩, realises42⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨fact238, fact242, fact243, fact248, fact251, fact244, fact252, fact253, fact254, fact256, fact257, fact258, fact241, fact259, fact240, fact250, fact260, fact249, fact261, fact262, fact245, fact263, fact237, fact264, fact265, fact266, fact267, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false fact238) (dec_false fact242) (dec_false fact243) (dec_true fact248) (dec_false fact251) (dec_true fact244) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact241) (dec_false fact259) (dec_true fact240) (dec_false fact250) (dec_false fact260) (dec_false fact249) (dec_false fact261) (dec_false fact262) (dec_true fact245) (dec_false fact263) (dec_false fact237) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨fact239, fact235⟩, realises60⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact270, fact278, fact284, fact294, fact295, fact277, fact298, fact300, fact309, fact319, fact325, fact327, fact333, fact334, fact337, fact341, fact348, fact349, fact352, fact353, fact358, fact359, fact360, fact364, fact365, fact366, fact367, fact380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false fact270) (dec_false fact278) (dec_true fact284) (dec_true fact294) (dec_false fact295) (dec_false fact277) (dec_false fact298) (dec_false fact300) (dec_true fact309) (dec_true fact319) (dec_true fact325) (dec_true fact327) (dec_true fact333) (dec_true fact334) (dec_false fact337) (dec_false fact341) (dec_false fact348) (dec_false fact349) (dec_false fact352) (dec_false fact353) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact381, fact382⟩, realises93⟩
-- 0011000011111100000010000010: product(cantor-set, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact386, fact388, fact390, fact395, fact397, fact400, fact401, fact402, fact404, fact407, fact409, fact410, fact413, fact416, fact418, fact420, fact422, fact421, fact424, fact426, fact428, fact431, fact435, fact437, fact439, fact441, fact403, fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  Core.mk_realises 68173580 (dec_false fact386) (dec_false fact388) (dec_true fact390) (dec_true fact395) (dec_false fact397) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact404) (dec_true fact407) (dec_true fact409) (dec_true fact410) (dec_true fact413) (dec_true fact416) (dec_false fact418) (dec_false fact420) (dec_false fact422) (dec_false fact421) (dec_false fact424) (dec_false fact426) (dec_true fact428) (dec_false fact431) (dec_false fact435) (dec_false fact437) (dec_false fact439) (dec_false fact441) (dec_true fact403) (dec_false fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact445, fact417⟩, realises94⟩
-- 0011011111111100000000000000: product(cantor-set, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.Helly.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) := ⟨fact448, fact449, fact450, fact452, fact454, fact458, fact459, fact460, fact461, fact462, fact464, fact465, fact466, fact467, fact469, fact470, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact481, fact484, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.Helly.Space)) = (fun i ↦ (16364 : Nat).testBit i.val) :=
  Core.mk_realises 16364 (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_true fact452) (dec_false fact454) (dec_true fact458) (dec_true fact459) (dec_true fact460) (dec_true fact461) (dec_true fact462) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_false fact469) (dec_false fact470) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact481) (dec_false fact484) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16364 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact488, fact468⟩, realises129⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
