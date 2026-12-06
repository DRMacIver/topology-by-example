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
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic2 (SecondCountableTopology TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(SecondCountableTopology (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (SecondCountableTopology (sp0)) ↔ (SecondCountableTopology TopologyByExample.ConcentricCircles) ∧ (SecondCountableTopology TopologyByExample.Helly.Space))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp0)) :=
  propLogic2 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Countable (sp0)) :=
  propLogic2 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic13 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1) : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic13 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic21 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact8 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic43 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles)) fact12 fact13 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic43 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact15 fact16 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space))) fact14 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic39 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) fact12 fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : FirstCountableTopology (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.ConcentricCircles) ∧ (FirstCountableTopology TopologyByExample.Helly.Space))) fact23 fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : FrechetUrysohnSpace (sp0) :=
  propLogic4 (FirstCountableTopology (sp0)) (FrechetUrysohnSpace (sp0)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp0)) : FrechetUrysohnSpace (sp0))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : SequentialSpace (sp0) :=
  propLogic4 (FrechetUrysohnSpace (sp0)) (SequentialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)) : SequentialSpace (sp0))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic4 (FirstCountableTopology TopologyByExample.ConcentricCircles) (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)) : FrechetUrysohnSpace TopologyByExample.ConcentricCircles)) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)) : SequentialSpace TopologyByExample.ConcentricCircles)) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic13 (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles)) fact29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic13 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space))) fact30 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles)) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : TopologyByExample.RadialSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space))) fact35 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 (CompactSpace TopologyByExample.ConcentricCircles) (CountablyCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)) : CountablyCompactSpace TopologyByExample.ConcentricCircles)) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic12 (CountablyCompactSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (SeqCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) : SeqCompactSpace TopologyByExample.ConcentricCircles)) fact29 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic12 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact32 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : SeqCompactSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.ConcentricCircles) ∧ (SeqCompactSpace TopologyByExample.Helly.Space))) fact39 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic13 (T1Space TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)) : T1Space TopologyByExample.ConcentricCircles)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic49 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact43 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.ConcentricCircles) (TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) : ¬(CompletelyNormalSpace TopologyByExample.ConcentricCircles))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic58 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)))) fact49 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 (CompactSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)) : SigmaCompactSpace TopologyByExample.ConcentricCircles)) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic13 (LindelofSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)) : LindelofSpace TopologyByExample.ConcentricCircles)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic38 (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (LindelofSpace TopologyByExample.ConcentricCircles) (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)) : HereditarilyLindelofSpace TopologyByExample.ConcentricCircles)) fact53 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) ∧ (PerfectlyNormalSpace TopologyByExample.Helly.Space))) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact16 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.ConcentricCircles) ∧ (CompletelyNormalSpace TopologyByExample.Helly.Space))) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogic51 (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact43 fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic13 (T0Space TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)) : T0Space TopologyByExample.ConcentricCircles)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic50 (T0Space TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)) : TotallySeparatedSpace TopologyByExample.ConcentricCircles)) fact66 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogic10 (ExtremallyDisconnected TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact13 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.ConcentricCircles) ∧ (ExtremallyDisconnected TopologyByExample.Helly.Space))) fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic14 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles)) fact12 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic13 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)) : CompletelyRegularSpace TopologyByExample.ConcentricCircles)) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogic40 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.FSpace TopologyByExample.ConcentricCircles) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles))) fact73 fact13 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.FSpace TopologyByExample.Helly.Space))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h130 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h129 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h130 fact60
  exact h129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic36 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic13 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic5 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact79 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact78 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(PreconnectedSpace (sp0)) :=
  have _h148 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h149 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : CompactSpace (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.ConcentricCircles) ∧ (CompactSpace TopologyByExample.Helly.Space))) fact12 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : T2Space (sp0) :=
  propLogic21 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.Helly.Space)) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.ConcentricCircles) ∧ (T2Space TopologyByExample.Helly.Space))) fact13 fact16
-- 0011000111111100000000000000: sum(concentric-circles, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(Finite ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact4, fact6, fact11, fact18, fact21, fact5, fact22, fact25, fact26, fact27, fact34, fact37, fact42, fact47, fact51, fact56, fact59, fact60, fact62, fact65, fact69, fact71, fact75, fact76, fact77, fact83, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact4) (dec_false fact6) (dec_true fact11) (dec_true fact18) (dec_false fact21) (dec_false fact5) (dec_false fact22) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_true fact34) (dec_true fact37) (dec_true fact42) (dec_true fact47) (dec_false fact51) (dec_false fact56) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact65) (dec_false fact69) (dec_false fact71) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact83) (dec_false fact85) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact87, fact88⟩, realises27⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
