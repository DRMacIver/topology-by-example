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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (Circle) ⊕ (TopologyByExample.CompactUncountableStar)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.ContinuumCube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := OnePoint (WithDiscreteTopology ℝ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact1 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (Finite (sp0)) ↔ (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (Finite TopologyByExample.StoneCechUncountable.Space))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact14 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact14 fact0 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(FirstCountableTopology (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact9 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact14 fact0 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (FrechetUrysohnSpace (sp0)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact25 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(SequentialSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SequentialSpace (sp0)) ↔ (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SequentialSpace TopologyByExample.StoneCechUncountable.Space))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(SeqCompactSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact33 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)))) fact32 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact0 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space))) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic79 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact14 fact0 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact49 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space))) fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h95 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h94 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) h95 fact39
  exact h94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)))) fact14 fact56 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space))) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact60 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(PreconnectedSpace (sp0)) :=
  have _h108 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have _h109 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : CompactSpace (sp0) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompactSpace TopologyByExample.StoneCechUncountable.Space))) fact14 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : T2Space (sp0) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (T2Space TopologyByExample.StoneCechUncountable.Space))) fact0 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic92 (CompactSpace TopologyByExample.ContinuumCube) (Countable TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact68 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic2 (Countable TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)) : Countable TopologyByExample.ContinuumCube)) fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(Finite (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Finite (sp2)) ↔ (Finite TopologyByExample.ContinuumCube) ∧ (Finite TopologyByExample.Helly.Space))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : T1Space TopologyByExample.ContinuumCube :=
  propLogic17 (T1Space TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)) : T1Space TopologyByExample.ContinuumCube)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : T1Space TopologyByExample.Helly.Space :=
  propLogic17 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : T1Space (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (T1Space (sp2)) ↔ (T1Space TopologyByExample.ContinuumCube) ∧ (T1Space TopologyByExample.Helly.Space))) fact74 fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyPathConnectedSpace TopologyByExample.ContinuumCube)) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic79 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact68 fact73 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic0 (DiscreteTopology TopologyByExample.ContinuumCube) (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic51 (DiscreteTopology TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)) : DiscreteTopology TopologyByExample.ContinuumCube)) fact79 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.TotallyPathDisconnectedSpace (sp2)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(Countable (sp2)) :=
  propLogic75 (Countable (sp2)) (T1Space (sp2)) (TopologyByExample.TotallyPathDisconnectedSpace (sp2)) (fun _ _ ↦ («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp2)) : TopologyByExample.TotallyPathDisconnectedSpace (sp2))) fact77 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 (CompactSpace TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic15 (RegularSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)) : RegularSpace TopologyByExample.ContinuumCube)) fact73 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic30 (RegularSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube)) fact88 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact92 fact75 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space))) fact91 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space))) fact88 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact103 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic6 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ContinuumCube) (FirstCountableTopology TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)) : Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) fact68 fact73 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(FirstCountableTopology (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.ContinuumCube) ∧ (FirstCountableTopology TopologyByExample.Helly.Space))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic9 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact68 fact73 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.ContinuumCube) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 (CompactSpace TopologyByExample.ContinuumCube) (CountablyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)) : CountablyCompactSpace TopologyByExample.ContinuumCube)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.ContinuumCube) (SequentialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact111 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(SequentialSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.ContinuumCube) ∧ (SequentialSpace TopologyByExample.Helly.Space))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(SeqCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.ContinuumCube) ∧ (SeqCompactSpace TopologyByExample.Helly.Space))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic54 (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube)) fact118 fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.ContinuumCube) ∧ (PerfectlyNormalSpace TopologyByExample.Helly.Space))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact73 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.ContinuumCube) ∧ (CompletelyNormalSpace TopologyByExample.Helly.Space))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyConnectedSpace TopologyByExample.ContinuumCube)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (ZeroDimensionalSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact129 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.ContinuumCube) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic17 (PreconnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)) : PreconnectedSpace TopologyByExample.ContinuumCube)) fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic16 (CompactSpace TopologyByExample.ContinuumCube) (NormalSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)) : NormalSpace TopologyByExample.ContinuumCube)) fact68 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 (CompactSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact68 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic92 (NormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube)) fact135 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube)) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic12 (PreconnectedSpace TopologyByExample.ContinuumCube) (ExtremallyDisconnected TopologyByExample.ContinuumCube) (PreirreducibleSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)) : PreirreducibleSpace TopologyByExample.ContinuumCube)) fact134 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.ContinuumCube) ∧ (ExtremallyDisconnected TopologyByExample.Helly.Space))) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic16 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube)) fact68 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)) : CompletelyRegularSpace TopologyByExample.ContinuumCube)) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.FSpace TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube))) fact142 fact73 fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.FSpace TopologyByExample.Helly.Space))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h245 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h244 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) h245 fact97
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace TopologyByExample.ContinuumCube) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ContinuumCube) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ContinuumCube) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) fact68 fact92 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact147 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact103 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact88 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(PreconnectedSpace (sp2)) :=
  have _h264 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h265 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : CompactSpace (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.ContinuumCube) ∧ (CompactSpace TopologyByExample.Helly.Space))) fact68 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : T2Space (sp2) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.ContinuumCube) ∧ (T2Space TopologyByExample.Helly.Space))) fact73 fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic2 (FirstCountableTopology TopologyByExample.ContinuumCube) (SecondCountableTopology TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)) : FirstCountableTopology TopologyByExample.ContinuumCube)) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(SecondCountableTopology (sp5)) :=
  have _h275 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology TopologyByExample.ContinuumCube)))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(Countable (sp5)) :=
  have _h279 : Nonempty (ℕ → Bool) := inferInstance
  have _h280 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (Countable (sp5)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.ContinuumCube))) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h283 : Nonempty (ℕ → Bool) := inferInstance
  have _h284 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : Finite Bool :=
  have h291 : Finite Bool := inferInstance
  let : Finite Bool := h291
  (by
    let X := Bool
    let h_finite := h291
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp5)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : TopologyByExample.WeightAtMostContinuum (sp5))) fact169 fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h297 : Nonempty (ℕ → Bool) := inferInstance
  have _h298 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : TopologicalSpace.SeparableSpace Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic97 (TopologicalSpace.SeparableSpace (sp5)) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : TopologicalSpace.SeparableSpace (sp5))) fact173 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)) : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(FirstCountableTopology (sp5)) :=
  have _h309 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((FirstCountableTopology (sp5)) → (FirstCountableTopology TopologyByExample.ContinuumCube)))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h313 : Nonempty (ℕ → Bool) := inferInstance
  have _h314 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.RadialSpace (sp5)) → (TopologyByExample.RadialSpace (ℕ → Bool))) ∧ ((TopologyByExample.RadialSpace (sp5)) → (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic0 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(SequentialSpace (sp5)) :=
  have _h318 : Nonempty (ℕ → Bool) := inferInstance
  have _h319 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((SequentialSpace (sp5)) → (SequentialSpace (ℕ → Bool))) ∧ ((SequentialSpace (sp5)) → (SequentialSpace TopologyByExample.ContinuumCube)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h322 : Nonempty (ℕ → Bool) := inferInstance
  have _h323 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.CountablyTightSpace (sp5)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp5)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h327 : Nonempty (ℕ → Bool) := inferInstance
  have _h328 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic165 _ _ _ ((«conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (TopologyByExample.ContainsBetaNat (sp5))))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : T2Space (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : T2Space (sp5) :=
  propLogic97 (T2Space (sp5)) (T2Space TopologyByExample.ContinuumCube) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : T2Space (sp5))) fact185 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(SeqCompactSpace (sp5)) :=
  propLogic8 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact181 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : SeqCompactSpace Bool :=
  propLogic42 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact188 fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : SeqCompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact191 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h353 : Nonempty (ℕ → Bool) := inferInstance
  have _h354 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h357 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace TopologyByExample.ContinuumCube)))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h360 : Nonempty (ℕ → Bool) := inferInstance
  have _h361 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.HereditarilyParacompactSpace (sp5)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp5)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h364 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((CompletelyNormalSpace (sp5)) → (CompletelyNormalSpace TopologyByExample.ContinuumCube)))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h367 : Nonempty (ℕ → Bool) := inferInstance
  have _h368 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(Subsingleton Bool) :=
  have h373 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h373
  (by
    let X := Bool
    let h_nontrivial := h373
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic95 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h375 : Nonempty (ℕ → Bool) := inferInstance
  have _h376 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h379 : Nonempty (ℕ → Bool) := inferInstance
  have _h380 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace TopologyByExample.ContinuumCube))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic51 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact191 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic35 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact185 fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h387 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected (ℕ → Bool))))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic59 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact208 fact185 fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h398 : Nonempty (ℕ → Bool) := inferInstance
  have _h399 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace TopologyByExample.ContinuumCube)))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h402 : Nonempty (ℕ → Bool) := inferInstance
  have _h403 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ContinuumCube) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)))) fact68 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : TopologyByExample.DyadicSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.DyadicSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)) : TopologyByExample.DyadicSpace Bool)) fact188 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.DyadicSpace Bool) (TopologyByExample.DyadicSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-dyadic» (X := (Bool)) : TopologyByExample.DyadicSpace (ℕ → Bool))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic97 (TopologyByExample.DyadicSpace (sp5)) (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) (TopologyByExample.DyadicSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : TopologyByExample.DyadicSpace (sp5))) fact213 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h412 : Nonempty (ℕ → Bool) := inferInstance
  have _h413 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h416 : Nonempty (ℕ → Bool) := inferInstance
  have _h417 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(PreconnectedSpace Bool) :=
  propLogic103 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact182 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic66 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(PreconnectedSpace (sp5)) :=
  have _h424 : Nonempty (ℕ → Bool) := inferInstance
  have _h425 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : CompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : CompactSpace (sp5) :=
  propLogic97 (CompactSpace (sp5)) (CompactSpace TopologyByExample.ContinuumCube) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)) : CompactSpace (sp5))) fact220 fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(SecondCountableTopology (sp1)) :=
  have _h437 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.ConcentricCircles)))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(Finite (sp1)) :=
  propLogic0 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogic79 (CompactSpace TopologyByExample.ConcentricCircles) (Countable TopologyByExample.ConcentricCircles) (∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)) : ∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) fact227 fact228 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(Countable (sp1)) :=
  have _h443 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h444 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Countable (sp1)) ↔ (Countable TopologyByExample.ConcentricCircles) ∧ (Countable TopologyByExample.FranklinCompact.Space))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1) : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum)) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp1) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp1) ≤ Cardinal.continuum)) fact233 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic49 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles)) fact227 fact228 fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact237 fact238 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp1)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.WeightAtMostContinuum (sp1))) fact236 fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) fact227 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h461 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h462 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h465 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h468 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(FirstCountableTopology (sp1)) :=
  have _h473 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space)))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact250 fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h481 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h482 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic0 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : SequentialSpace (sp1) :=
  propLogic133 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SequentialSpace TopologyByExample.ConcentricCircles) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp1))) ∧ ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (FirstCountableTopology TopologyByExample.ConcentricCircles) → (SequentialSpace TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp1))))) fact227 fact228 fact254 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FirstCountableTopology TopologyByExample.ConcentricCircles) (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)) : FrechetUrysohnSpace TopologyByExample.ConcentricCircles)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)) : SequentialSpace TopologyByExample.ConcentricCircles)) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic118 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp1))) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp1))))) fact227 fact228 fact258 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (CountablyCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)) : CountablyCompactSpace TopologyByExample.ConcentricCircles)) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (SeqCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) : SeqCompactSpace TopologyByExample.ConcentricCircles)) fact257 fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic62 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact237 fact238 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : SeqCompactSpace (sp1) :=
  propLogic15 (SeqCompactSpace (sp1)) (SeqCompactSpace TopologyByExample.ConcentricCircles) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace (sp1))) fact261 fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic17 (T1Space TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)) : T1Space TopologyByExample.ConcentricCircles)) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact265 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h510 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h511 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : T2Space (sp1) :=
  propLogic15 (T2Space (sp1)) (T2Space TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : T2Space (sp1))) fact228 fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact270 fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)) : SigmaCompactSpace TopologyByExample.ConcentricCircles)) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (LindelofSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)) : LindelofSpace TopologyByExample.ConcentricCircles)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (LindelofSpace TopologyByExample.ConcentricCircles) (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)) : HereditarilyLindelofSpace TopologyByExample.ConcentricCircles)) fact273 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h526 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.ConcentricCircles)))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact238 fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h531 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h532 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h535 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h540 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h541 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)))) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogic75 (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact265 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h548 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h549 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic17 (T0Space TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)) : T0Space TopologyByExample.ConcentricCircles)) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic37 (T0Space TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)) : TotallySeparatedSpace TopologyByExample.ConcentricCircles)) fact286 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h558 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h559 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact228 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h564 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.ConcentricCircles)))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic16 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles)) fact227 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)) : CompletelyRegularSpace TopologyByExample.ConcentricCircles)) fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.FSpace TopologyByExample.ConcentricCircles) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles))) fact293 fact228 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h573 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h574 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h577 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h578 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.ConcentricCircles) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact227 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h581 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h582 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact237 fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact299 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h591 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h592 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h597 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h598 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(PreconnectedSpace (sp1)) :=
  have _h601 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h602 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PreconnectedSpace (sp1)) ↔ (PreconnectedSpace TopologyByExample.ConcentricCircles) ∧ (PreconnectedSpace TopologyByExample.FranklinCompact.Space))) fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : CompactSpace (sp1) :=
  propLogic15 (CompactSpace (sp1)) (CompactSpace TopologyByExample.ConcentricCircles) (CompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) : CompactSpace (sp1))) fact227 fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (Finite (sp3)) ↔ (Finite Circle) ∧ (Finite TopologyByExample.CompactUncountableStar))) fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) : ∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace Circle) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar))) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact315 fact317 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic29 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum))) fact319 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact322 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic49 (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar)) fact326 fact327 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar))) fact325 fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) : PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(FirstCountableTopology (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology Circle) ∧ (FirstCountableTopology TopologyByExample.CompactUncountableStar))) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic119 (CompactSpace TopologyByExample.CompactUncountableStar) (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar)) fact326 fact327 fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : FrechetUrysohnSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace Circle) ∧ (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar))) fact336 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)) : SequentialSpace TopologyByExample.CompactUncountableStar)) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : SequentialSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (SequentialSpace (sp3)) ↔ (SequentialSpace Circle) ∧ (SequentialSpace TopologyByExample.CompactUncountableStar))) fact340 fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar)) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar))) fact344 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.RadialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar)) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : TopologyByExample.RadialSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace Circle) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar))) fact347 fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact340 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (CompactSpace TopologyByExample.CompactUncountableStar) (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)) : CountablyCompactSpace TopologyByExample.CompactUncountableStar)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic30 (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (SeqCompactSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) : SeqCompactSpace TopologyByExample.CompactUncountableStar)) fact341 fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : SeqCompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace Circle) ∧ (SeqCompactSpace TopologyByExample.CompactUncountableStar))) fact350 fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact315 fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic54 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact354 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : PerfectlyNormalSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : CompletelyNormalSpace Circle :=
  propLogic17 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic34 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) : ¬(CompletelyNormalSpace TopologyByExample.CompactUncountableStar))) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : ((TopologyByExample.ContainsBetaNat Circle) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat Circle) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)))) fact359 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace Circle) ∧ (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar))) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar))) fact364 fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : CompletelyNormalSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace Circle) ∧ (CompletelyNormalSpace TopologyByExample.CompactUncountableStar))) fact358 fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar))) fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact315 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic31 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact369 fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(PreirreducibleSpace Circle) :=
  propLogic35 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact317 fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(IndiscreteTopology Circle) :=
  propLogic2 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic5 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact375 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact375 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected Circle) ∧ (ExtremallyDisconnected TopologyByExample.CompactUncountableStar))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact383 fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic59 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact385 fact317 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace Circle) ∧ (TopologyByExample.FSpace TopologyByExample.CompactUncountableStar))) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : ((CompactSpace Circle) → (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace Circle) → (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ ((CompactSpace Circle) → (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder)))) fact315 fact326 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar)) : ∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar))) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact315 fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : TopologyByExample.EberleinCompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar))) fact392 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar)) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar))) fact395 fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(PreconnectedSpace (sp3)) :=
  have _h755 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h756 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : CompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (CompactSpace (sp3)) ↔ (CompactSpace Circle) ∧ (CompactSpace TopologyByExample.CompactUncountableStar))) fact315 fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : T2Space (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)) : (T2Space (sp3)) ↔ (T2Space Circle) ∧ (T2Space TopologyByExample.CompactUncountableStar))) fact317 fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(Finite (sp4)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)) : (Finite (sp4)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (sp6)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : TopologyByExample.EberleinCompactSpace (sp6) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (sp6)) (TopologyByExample.EberleinCompactSpace (sp6)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp6)) : TopologyByExample.CorsonCompactSpace (sp6))) fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(FirstCountableTopology (sp6)) :=
  have h771 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h771
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h771
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic2 (FirstCountableTopology (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (sp6)) : FirstCountableTopology (sp6))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)) : TopologicalSpace.MetrizableSpace (sp6))) fact403 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (sp6)))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : Cardinal.mk (sp6) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk (sp6) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (sp6)) (h1 := h1) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (sp6) ≤ Cardinal.continuum))) fact410 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : CompactSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : T2Space (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic49 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (CompactSpace (sp6)) (T2Space (sp6)) (TopologyByExample.WeightAtMostContinuum (sp6)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp6)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (sp6))) fact414 fact415 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (sp6)))) fact169 fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (sp6)))) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2) : TopologicalSpace.MetrizableSpace (sp6))) fact402 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(FirstCountableTopology (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (sp6)))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : FirstCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic11 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)) : FrechetUrysohnSpace (ℕ → Bool))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : TopologyByExample.HereditarilyParacompactSpace (sp6) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : FrechetUrysohnSpace (sp6) :=
  propLogic119 (CompactSpace (sp6)) (FrechetUrysohnSpace (sp6)) (TopologyByExample.HereditarilyParacompactSpace (sp6)) (T2Space (sp6)) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (sp6)) : FrechetUrysohnSpace (sp6))) fact414 fact415 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : FrechetUrysohnSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (sp6)))) fact424 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : SequentialSpace (ℕ → Bool) :=
  propLogic11 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)) : SequentialSpace (ℕ → Bool))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : SequentialSpace (sp6) :=
  propLogic11 (FrechetUrysohnSpace (sp6)) (SequentialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)) : SequentialSpace (sp6))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : SequentialSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)) : (SequentialSpace (sp4)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (sp6)))) fact428 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : SecondCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (sp6)) (SequentialSpace (sp6)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp6)) : TopologyByExample.CountablyTightSpace (sp6))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (sp6)))) fact433 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h824 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h823 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic11 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h824 fact436
    exact h823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : TopologyByExample.RadialSpace (sp6) :=
  propLogic11 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : TopologyByExample.RadialSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (sp6)))) fact437 fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : SeqCompactSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : SeqCompactSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (sp6)))) fact191 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (sp6))))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h836 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h835 : CompletelyNormalSpace (ℕ → Bool) := propLogic17 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h836 fact436
    exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic34 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact415 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp6)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (sp6))))) fact444 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : CountablyCompactSpace (sp6) :=
  propLogic11 (CompactSpace (sp6)) (CountablyCompactSpace (sp6)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (sp6)) : CountablyCompactSpace (sp6))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic5 (CountablyCompactSpace (sp6)) (FirstCountableTopology (sp6)) (PerfectlyNormalSpace (sp6)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)) : FirstCountableTopology (sp6))) fact447 fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (sp6)))) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-metrizable» (X := (Bool)) : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)) : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (sp6)))) fact451 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : TopologyByExample.AlmostDiscreteSpace (sp6) :=
  have h856 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h856
  have h857 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h856
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h857
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h856
    let h_infinite := h857
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : CompletelyNormalSpace (sp6) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (sp6)) (CompletelyNormalSpace (sp6)) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (sp6)) : CompletelyNormalSpace (sp6))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : CompletelyNormalSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (sp6)))) fact443 fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (sp6)) : TopologicalSpace.SeparableSpace (sp6))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (sp6)))) fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (sp6)))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ZeroDimensionalSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ZeroDimensionalSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (sp6)))) fact459 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (sp6)))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (sp6)))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h877 : (CompactSpace (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (sp6)) → (FirstCountableTopology (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2 h3
    let : CompactSpace (sp6) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (sp6) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (sp6))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (sp6))
  have h876 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic120 (CompactSpace (sp6)) (FirstCountableTopology (sp6)) (TopologyByExample.HereditarilyParacompactSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) h877 fact414 fact425 fact404
  exact h876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp6)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp6)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp6)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))) fact220 fact414 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic12 (CompletelyNormalSpace (sp6)) (TopologyByExample.DyadicSpace (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp6)) : TopologicalSpace.MetrizableSpace (sp6))) fact454 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (sp6)))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact188 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (sp6)))) fact469 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (sp6)))) fact472 fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(PreconnectedSpace (sp4)) :=
  have _h896 : Nonempty (ℕ → Bool) := inferInstance
  have _h897 : Nonempty (sp6) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp6)) : ((PreconnectedSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : CompactSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)) : (CompactSpace (sp4)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (sp6)))) fact220 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : T2Space (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)) : (T2Space (sp4)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (sp6)))) fact185 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(Finite (sp6)) :=
  have h904 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h904
  have h905 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h904
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h905
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h904
    let h_infinite := h905
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(Cardinal.mk (sp6) < Cardinal.continuum) :=
  propLogic13 (Cardinal.mk (sp6) = Cardinal.continuum) (Cardinal.mk (sp6) < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (sp6)) (h1 := h1) : ¬(Cardinal.mk (sp6) < Cardinal.continuum))) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ¬(Countable (sp6)) :=
  propLogic2 (Cardinal.mk (sp6) < Cardinal.continuum) (Countable (sp6)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (sp6)) : Cardinal.mk (sp6) < Cardinal.continuum)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic25 (Finite (sp6)) (TopologyByExample.HasNontrivialConvergentSequence (sp6)) (SeqCompactSpace (sp6)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp6)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (sp6))) fact440 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (sp6)) (TopologyByExample.ScatteredSpace (sp6)) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (sp6)) : TopologyByExample.ScatteredSpace (sp6))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic51 (Finite (sp6)) (SeqCompactSpace (sp6)) (TopologyByExample.SequentiallyDiscreteSpace (sp6)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (sp6)) : Finite (sp6))) fact440 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic35 (ExtremallyDisconnected (sp6)) (TopologyByExample.SequentiallyDiscreteSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (sp6)) : TopologyByExample.SequentiallyDiscreteSpace (sp6))) fact415 fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : CompletelyRegularSpace (sp6) :=
  propLogic17 (CompletelyRegularSpace (sp6)) (ZeroDimensionalSpace (sp6)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp6)) : CompletelyRegularSpace (sp6))) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic59 (CompletelyRegularSpace (sp6)) (TopologyByExample.FSpace (sp6)) (TopologyByExample.HasNontrivialConvergentSequence (sp6)) (T2Space (sp6)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp6)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp6)))) fact484 fact415 fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : T1Space (sp6) :=
  propLogic17 (T1Space (sp6)) (T2Space (sp6)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (sp6)) : T1Space (sp6))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : TotallyDisconnectedSpace (sp6) :=
  propLogic42 (TopologyByExample.ScatteredSpace (sp6)) (T1Space (sp6)) (TotallyDisconnectedSpace (sp6)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp6)) : TotallyDisconnectedSpace (sp6))) fact481 fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(DiscreteTopology (sp6)) :=
  propLogic13 (TopologyByExample.AlmostDiscreteSpace (sp6)) (DiscreteTopology (sp6)) (fun _ ↦ («conditional_rule.almost-discrete-implies-not-discrete» (X := (sp6)) : ¬(DiscreteTopology (sp6)))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(PreconnectedSpace (sp6)) :=
  propLogic35 (PreconnectedSpace (sp6)) (DiscreteTopology (sp6)) (TotallyDisconnectedSpace (sp6)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)) : DiscreteTopology (sp6))) fact487 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic11 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (ℕ)) : TopologicalSpace.MetrizableSpace ℕ)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : T2Space ℕ :=
  propLogic11 (TopologicalSpace.MetrizableSpace ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (ℕ)) : T2Space ℕ)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : T1Space ℕ :=
  propLogic17 (T1Space ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (ℕ)) : T1Space ℕ)) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : T1Space (OnePoint (ℕ)) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (ℕ)) : (T1Space (OnePoint (ℕ))) ↔ (T1Space ℕ))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(Finite ℕ) :=
  have h944 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h944
  (by
    let X := ℕ
    let h_infinite := h944
    exact (Infinite.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(CompactSpace ℕ) :=
  propLogic103 (CompactSpace ℕ) (DiscreteTopology ℕ) (Finite ℕ) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (ℕ)) : Finite ℕ)) fact490 fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic108 _ _ ((«conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)) : ((DiscreteTopology (OnePoint (ℕ))) → (CompactSpace ℕ)))) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic35 (AlexandrovDiscrete (OnePoint (ℕ))) (DiscreteTopology (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))) : DiscreteTopology (OnePoint (ℕ)))) fact494 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic2 (AlexandrovDiscrete (OnePoint (ℕ))) (Finite (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.finite-implies-alexandrov» (X := (OnePoint (ℕ))) : AlexandrovDiscrete (OnePoint (ℕ)))) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : Countable ℕ :=
  have h951 : Countable ℕ := inferInstance
  let : Countable ℕ := h951
  (by
    let X := ℕ
    let h_countable := h951
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : Countable (OnePoint (ℕ)) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (ℕ)) : (Countable (OnePoint (ℕ))) ↔ (Countable ℕ))) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic17 (Cardinal.mk ℕ < Cardinal.continuum) (Countable ℕ) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)) : Cardinal.mk ℕ < Cardinal.continuum)) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk ℕ ≤ Cardinal.continuum) (Cardinal.mk ℕ < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1) : Cardinal.mk ℕ ≤ Cardinal.continuum)) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)) : (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ↔ (Cardinal.mk ℕ ≤ Cardinal.continuum))) fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : WeaklyLocallyCompactSpace ℕ :=
  propLogic11 (DiscreteTopology ℕ) (WeaklyLocallyCompactSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)) : WeaklyLocallyCompactSpace ℕ)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic11 (Countable ℕ) (TopologicalSpace.SeparableSpace ℕ) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (ℕ)) : TopologicalSpace.SeparableSpace ℕ)) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : SecondCountableTopology ℕ :=
  propLogic16 (TopologicalSpace.MetrizableSpace ℕ) (SecondCountableTopology ℕ) (TopologicalSpace.SeparableSpace ℕ) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)) : SecondCountableTopology ℕ)) fact491 fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic11 (SecondCountableTopology ℕ) (TopologyByExample.WeightAtMostContinuum ℕ) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (ℕ)) : TopologyByExample.WeightAtMostContinuum ℕ)) fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic153 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)) : ((WeaklyLocallyCompactSpace ℕ) → (T2Space ℕ) → (TopologyByExample.WeightAtMostContinuum ℕ) → (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)))) ∧ ((WeaklyLocallyCompactSpace ℕ) → (T2Space ℕ) → (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) → (TopologyByExample.WeightAtMostContinuum ℕ)))) fact505 fact492 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : CompactSpace (OnePoint (ℕ)) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (ℕ)) : ((CompactSpace (OnePoint (ℕ))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : T2Space (OnePoint (ℕ)) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (ℕ)) : ((T2Space (OnePoint (ℕ))) → (T2Space ℕ)) ∧ ((T2Space (OnePoint (ℕ))) → (WeaklyLocallyCompactSpace ℕ)) ∧ ((T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (T2Space (OnePoint (ℕ)))))) fact492 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)) : TopologyByExample.HereditarilyParacompactSpace ℕ)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic166 _ _ _ _ ((«conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)) : ((T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (TopologyByExample.HereditarilyParacompactSpace ℕ) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) → (TopologyByExample.HereditarilyParacompactSpace ℕ)))) fact492 fact505 fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic11 (DiscreteTopology ℕ) (TopologyByExample.ScatteredSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (ℕ)) : TopologyByExample.ScatteredSpace ℕ)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (ℕ)) : (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ↔ (TopologyByExample.ScatteredSpace ℕ))) fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic167 (CompactSpace (OnePoint (ℕ))) (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) (T2Space (OnePoint (ℕ))) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))) : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)))) fact510 fact511 fact513 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace ℕ) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)) : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)) : (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic30 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)))) fact516 fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (ℕ)) : (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ↔ (TopologicalSpace.SeparableSpace ℕ))) fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h993 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h992 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic168 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) h993 fact500 fact490
    exact h992
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h994 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h991 : FirstCountableTopology (OnePoint (ℕ)) := propLogic64 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) h994 fact521 fact518
    exact h991
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic119 (CompactSpace (OnePoint (ℕ))) (FrechetUrysohnSpace (OnePoint (ℕ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) (T2Space (OnePoint (ℕ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))) : FrechetUrysohnSpace (OnePoint (ℕ)))) fact510 fact511 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (ℕ))) (SequentialSpace (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))) : SequentialSpace (OnePoint (ℕ)))) fact523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic11 (Countable ℕ) (TopologyByExample.HereditarilySeparableSpace ℕ) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)) : TopologyByExample.HereditarilySeparableSpace ℕ)) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ↔ (TopologyByExample.HereditarilySeparableSpace ℕ))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))) : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1006 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h1005 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic11 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) h1006 fact521
    exact h1005
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : FirstCountableTopology ℕ :=
  propLogic17 (FirstCountableTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (ℕ)) : FirstCountableTopology ℕ)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)) : ((FirstCountableTopology ℕ) → (SeqCompactSpace (OnePoint (ℕ)))))) fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) :=
  propLogic51 (DiscreteTopology (OnePoint (ℕ))) (FrechetUrysohnSpace (OnePoint (ℕ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (OnePoint (ℕ))) : DiscreteTopology (OnePoint (ℕ)))) fact523 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (OnePoint (ℕ))) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ)))) fact494 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : PerfectlyNormalSpace ℕ :=
  propLogic11 (TopologicalSpace.MetrizableSpace ℕ) (PerfectlyNormalSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ)) : PerfectlyNormalSpace ℕ)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : CompletelyNormalSpace ℕ :=
  propLogic17 (CompletelyNormalSpace ℕ) (PerfectlyNormalSpace ℕ) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ)) : CompletelyNormalSpace ℕ)) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic73 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)) : ((CompletelyNormalSpace ℕ) → (T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (CompletelyNormalSpace (OnePoint (ℕ)))))) fact534 fact492 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic34 (CompletelyNormalSpace (OnePoint (ℕ))) (TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint (ℕ))) : ¬(CompletelyNormalSpace (OnePoint (ℕ))))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : NormalSpace (OnePoint (ℕ)) :=
  propLogic76 _ _ _ _ ((«conditional_rule.one-point-compactification-normal» (X := (ℕ)) : ((T1Space ℕ) → (NormalSpace (OnePoint (ℕ))) → (T2Space ℕ)) ∧ ((T1Space ℕ) → (NormalSpace (OnePoint (ℕ))) → (WeaklyLocallyCompactSpace ℕ)) ∧ ((T2Space ℕ) → (WeaklyLocallyCompactSpace ℕ) → (NormalSpace (OnePoint (ℕ)))))) fact492 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic62 (Countable (OnePoint (ℕ))) (NormalSpace (OnePoint (ℕ))) (PerfectlyNormalSpace (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))) : PerfectlyNormalSpace (OnePoint (ℕ)))) fact501 fact494 fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ZeroDimensionalSpace ℕ :=
  propLogic11 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)) : ZeroDimensionalSpace ℕ)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic101 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)) : ((ZeroDimensionalSpace ℕ) → (WeaklyLocallyCompactSpace ℕ) → (ZeroDimensionalSpace (OnePoint (ℕ)))))) fact539 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic35 (ExtremallyDisconnected (OnePoint (ℕ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) (T2Space (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (ℕ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ)))) fact511 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic36 (CompactSpace (OnePoint (ℕ))) (TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) (TopologyByExample.FSpace (OnePoint (ℕ))) (Finite (OnePoint (ℕ))) (T2Space (OnePoint (ℕ))) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4) : TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) fact510 fact511 fact499 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic16 (CompactSpace (OnePoint (ℕ))) (TopologyByExample.DyadicSpace (OnePoint (ℕ))) (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))) : TopologyByExample.DyadicSpace (OnePoint (ℕ)))) fact510 fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))) : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic42 (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) (T1Space (OnePoint (ℕ))) (TotallyDisconnectedSpace (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))) : TotallyDisconnectedSpace (OnePoint (ℕ)))) fact515 fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic35 (PreconnectedSpace (OnePoint (ℕ))) (DiscreteTopology (OnePoint (ℕ))) (TotallyDisconnectedSpace (OnePoint (ℕ))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))) : DiscreteTopology (OnePoint (ℕ)))) fact545 fact497
-- 0000000000000010000000000000: sum(beta-half-line-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact4, fact8, fact11, fact13, fact17, fact7, fact18, fact20, fact24, fact27, fact29, fact30, fact31, fact37, fact38, fact41, fact43, fact44, fact46, fact48, fact52, fact54, fact55, fact58, fact59, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false fact4) (dec_false fact8) (dec_false fact11) (dec_false fact13) (dec_false fact17) (dec_false fact7) (dec_false fact18) (dec_false fact20) (dec_false fact24) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact37) (dec_true fact38) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact52) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact59) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact66, fact67⟩, realises0⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact72, fact84, fact87, fact96, fact100, fact102, fact105, fact107, fact110, fact113, fact115, fact116, fact117, fact120, fact121, fact122, fact124, fact125, fact127, fact128, fact131, fact140, fact144, fact146, fact152, fact154, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact72) (dec_false fact84) (dec_false fact87) (dec_true fact96) (dec_false fact100) (dec_true fact102) (dec_true fact105) (dec_false fact107) (dec_false fact110) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact131) (dec_false fact140) (dec_false fact144) (dec_false fact146) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact158, fact159⟩, realises62⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact162, fact164, fact165, fact170, fact171, fact174, fact175, fact176, fact178, fact179, fact180, fact177, fact187, fact194, fact181, fact195, fact196, fact197, fact198, fact201, fact202, fact205, fact210, fact211, fact214, fact215, fact216, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_true fact170) (dec_false fact171) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact177) (dec_false fact187) (dec_true fact194) (dec_true fact181) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact201) (dec_false fact202) (dec_false fact205) (dec_false fact210) (dec_false fact211) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact221, fact186⟩, realises64⟩
-- 0011000001101100000000000000: product(concentric-circles, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact226, fact231, fact235, fact240, fact243, fact244, fact245, fact248, fact253, fact255, fact259, fact252, fact264, fact269, fact271, fact276, fact279, fact280, fact282, fact285, fact289, fact291, fact295, fact296, fact297, fact303, fact305, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13836 : Nat).testBit i.val) :=
  Core.mk_realises 13836 (dec_false fact226) (dec_false fact231) (dec_true fact235) (dec_true fact240) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact248) (dec_false fact253) (dec_true fact255) (dec_true fact259) (dec_false fact252) (dec_true fact264) (dec_true fact269) (dec_false fact271) (dec_false fact276) (dec_false fact279) (dec_false fact280) (dec_false fact282) (dec_false fact285) (dec_false fact289) (dec_false fact291) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact303) (dec_false fact305) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13836 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact308, fact270⟩, realises83⟩
-- 0011000011111100110000000110: sum(circle, compact-uncountable-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) := ⟨fact310, fact314, fact321, fact329, fact332, fact313, fact333, fact335, fact339, fact342, fact346, fact349, fact353, fact356, fact362, fact363, fact365, fact366, fact368, fact372, fact380, fact382, fact387, fact389, fact391, fact394, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  Core.mk_realises 100876044 (dec_false fact310) (dec_false fact314) (dec_true fact321) (dec_true fact329) (dec_false fact332) (dec_false fact313) (dec_false fact333) (dec_false fact335) (dec_true fact339) (dec_true fact342) (dec_true fact346) (dec_true fact349) (dec_true fact353) (dec_true fact356) (dec_false fact362) (dec_false fact363) (dec_true fact365) (dec_true fact366) (dec_false fact368) (dec_false fact372) (dec_false fact380) (dec_false fact382) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_true fact394) (dec_true fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), inferInstance, ⟨fact399, fact400⟩, realises100⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact401, fact408, fact413, fact417, fact418, fact407, fact420, fact421, fact427, fact430, fact435, fact439, fact441, fact442, fact446, fact449, fact452, fact455, fact457, fact458, fact461, fact462, fact463, fact465, fact467, fact470, fact473, fact474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false fact401) (dec_false fact408) (dec_true fact413) (dec_true fact417) (dec_false fact418) (dec_false fact407) (dec_false fact420) (dec_false fact421) (dec_true fact427) (dec_true fact430) (dec_true fact435) (dec_true fact439) (dec_true fact441) (dec_true fact442) (dec_false fact446) (dec_false fact449) (dec_true fact452) (dec_true fact455) (dec_false fact457) (dec_false fact458) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_false fact467) (dec_true fact470) (dec_true fact473) (dec_false fact474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact475, fact476⟩, realises104⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨fact477, fact479, fact412, fact416, fact405, fact406, fact419, fact404, fact426, fact429, fact434, fact438, fact440, fact480, fact445, fact448, fact425, fact454, fact456, fact481, fact460, fact483, fact485, fact464, fact466, fact402, fact403, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false fact477) (dec_false fact479) (dec_true fact412) (dec_true fact416) (dec_false fact405) (dec_false fact406) (dec_false fact419) (dec_false fact404) (dec_true fact426) (dec_true fact429) (dec_true fact434) (dec_true fact438) (dec_true fact440) (dec_true fact480) (dec_false fact445) (dec_false fact448) (dec_true fact425) (dec_true fact454) (dec_false fact456) (dec_true fact481) (dec_true fact460) (dec_false fact483) (dec_false fact485) (dec_false fact464) (dec_false fact466) (dec_true fact402) (dec_true fact403) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨fact414, fact415⟩, realises105⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact499, fact501, fact504, fact509, fact519, fact520, fact518, fact522, fact523, fact524, fact527, fact528, fact530, fact532, fact536, fact538, fact513, fact535, fact526, fact515, fact540, fact541, fact542, fact521, fact543, fact516, fact544, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact499) (dec_true fact501) (dec_true fact504) (dec_true fact509) (dec_true fact519) (dec_true fact520) (dec_true fact518) (dec_true fact522) (dec_true fact523) (dec_true fact524) (dec_true fact527) (dec_true fact528) (dec_true fact530) (dec_true fact532) (dec_false fact536) (dec_true fact538) (dec_true fact513) (dec_true fact535) (dec_true fact526) (dec_true fact515) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_true fact521) (dec_true fact543) (dec_true fact516) (dec_true fact544) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact510, fact511⟩, realises140⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
