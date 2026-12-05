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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalityBoundCoverage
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
public import TopologyByExample.Theorems.ConvexLocalArcs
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
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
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
public import TopologyByExample.Theorems.SquareConeArcs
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := OnePoint TopologyByExample.OpenLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := OnePoint TopologyByExample.LongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (SecondCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(SecondCountableTopology (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SecondCountableTopology (sp0)) ↔ (SecondCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp0)) :=
  propLogic2 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Countable (sp0)) :=
  propLogic2 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic10 (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic7 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space)) fact7 fact8 fact9 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic9 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic71 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space))) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic28 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic3 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact8 fact9 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(FirstCountableTopology (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) ∧ (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact12 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8 fact9 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic2 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic5 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : CountablyCompactSpace (sp0) :=
  propLogic72 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact26 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(SeqCompactSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(SequentialSpace (sp0)) :=
  propLogic6 (CountablyCompactSpace (sp0)) (SequentialSpace (sp0)) (SeqCompactSpace (sp0)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (sp0)) : SeqCompactSpace (sp0))) fact29 fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic15 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic14 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic75 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space))) fact7 fact35 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic15 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact37 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic9 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic73 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)))) fact36 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic83 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic14 (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic60 (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact44 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic10 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact9 fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic28 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact55 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic76 (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact54 fact9 fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space))) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic6 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact55 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic5 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.FSpace (sp0) :=
  propLogic72 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space))) fact7 fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h116 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h115 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h116 fact51
  exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic14 (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineRemainder.Space)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact68 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact69 fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic70 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(PreconnectedSpace (sp0)) :=
  have _h136 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have _h137 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic57 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : CompactSpace (sp0) :=
  propLogic72 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompactSpace TopologyByExample.StoneCechUncountable.Space))) fact8 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : T2Space (sp0) :=
  propLogic72 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.BetaHalfLineRemainder.Space) ∧ (T2Space TopologyByExample.StoneCechUncountable.Space))) fact9 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(SecondCountableTopology (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (SecondCountableTopology (Circle × Circle)))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(Finite (sp2)) :=
  propLogic2 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (CompactSpace TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space)) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (RegularSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)) : RegularSpace TopologyByExample.FortTwoToC.Space)) fact85 fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (RegularSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact88 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(Countable (sp2)) :=
  propLogic2 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact86 fact85 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic3 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact86 fact85 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact98 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(FirstCountableTopology (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology (Circle × Circle)))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic15 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact102 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic14 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic65 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact105 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact84 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : FrechetUrysohnSpace (sp2) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (sp2)) (FrechetUrysohnSpace (sp2)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)) : FrechetUrysohnSpace (sp2))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : SequentialSpace (sp2) :=
  propLogic5 (FrechetUrysohnSpace (sp2)) (SequentialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp2)) : SequentialSpace (sp2))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : CountablyCompactSpace Circle :=
  propLogic5 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : SecondCountableTopology Circle :=
  propLogic15 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact113 fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : SecondCountableTopology (Circle × Circle) :=
  propLogic65 (SecondCountableTopology Circle) (SecondCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)) : SecondCountableTopology (Circle × Circle))) fact115 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic14 (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)) (SecondCountableTopology (Circle × Circle)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle × Circle)) : TopologyByExample.HereditarilySeparableSpace (Circle × Circle))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic14 (TopologyByExample.CountablyTightSpace (Circle × Circle)) (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle × Circle)) : TopologyByExample.CountablyTightSpace (Circle × Circle))) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact112 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : FirstCountableTopology Circle :=
  propLogic14 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : FirstCountableTopology (Circle × Circle) :=
  propLogic65 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact121 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic5 (FirstCountableTopology (Circle × Circle)) (FrechetUrysohnSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)) : FrechetUrysohnSpace (Circle × Circle))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic5 (FrechetUrysohnSpace (Circle × Circle)) (TopologyByExample.RadialSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)) : TopologyByExample.RadialSpace (Circle × Circle))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : TopologyByExample.RadialSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact120 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic24 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact86 fact85 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : FrechetUrysohnSpace Circle :=
  propLogic5 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : SequentialSpace Circle :=
  propLogic5 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : SeqCompactSpace Circle :=
  propLogic13 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact128 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : SeqCompactSpace (Circle × Circle) :=
  propLogic65 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact129 fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : SeqCompactSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace (Circle × Circle)))) fact126 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact126 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic37 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact135 fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic52 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : T2Space Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : T2Space (Circle × Circle) :=
  propLogic65 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact138 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic27 (TopologyByExample.ContainsBetaNat (Circle × Circle)) (SeqCompactSpace (Circle × Circle)) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)) : ¬(SeqCompactSpace (Circle × Circle)))) fact139 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact137 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact142 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic65 (TopologicalSpace.MetrizableSpace Circle) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.MetrizableSpace (Circle × Circle))) fact103 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic14 (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)) : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle))) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact135 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : PerfectlyNormalSpace Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic78 _ _ _ _ _ ((«conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (SecondCountableTopology Circle) → (PerfectlyNormalSpace (Circle × Circle))))) fact102 fact138 fact148 fact102 fact138 fact148 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic14 (CompletelyNormalSpace (Circle × Circle)) (PerfectlyNormalSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)) : CompletelyNormalSpace (Circle × Circle))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : CompletelyNormalSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact136 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(DiscreteTopology Circle) :=
  propLogic6 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact102 fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic60 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact154 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h287 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h288 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic79 _ _ ((«conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)) : (TopologyByExample.ScatteredSpace (Circle × Circle)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace Circle))) fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic5 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : PreconnectedSpace Circle :=
  propLogic14 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(PreirreducibleSpace Circle) :=
  propLogic11 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact138 fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(IndiscreteTopology Circle) :=
  propLogic0 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic28 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact162 fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h305 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h306 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic79 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact126 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact85 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic30 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact172 fact85 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic32 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact174 fact85 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h326 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h325 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic48 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) h326 fact119 fact101
  exact h325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic65 (TopologyByExample.EberleinCompactSpace Circle) (TopologyByExample.EberleinCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.EberleinCompactSpace (Circle × Circle))) fact104 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.EberleinCompactSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact83 fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(PreconnectedSpace (sp2)) :=
  have _h336 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h338 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h338
  have h339 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h339
  have _h337 : Nonempty (Circle × Circle) := inferInstance
  propLogic57 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : CompactSpace (Circle × Circle) :=
  propLogic65 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact102 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : CompactSpace (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace (Circle × Circle)))) fact86 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : T2Space (sp2) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space (Circle × Circle)))) fact85 fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(SecondCountableTopology (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (SecondCountableTopology (sp1)) ↔ (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) ∧ (SecondCountableTopology (Circle × Circle)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(Finite (sp1)) :=
  propLogic2 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic14 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : RegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic6 (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact192 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(Countable (sp1)) :=
  propLogic2 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic9 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic14 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : TopologicalSpace.SeparableSpace Circle :=
  propLogic5 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic65 (TopologicalSpace.SeparableSpace Circle) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.SeparableSpace (Circle × Circle))) fact206 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic14 (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)) : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic35 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact205 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic14 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic5 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : T2Space TopologyByExample.CantorCubeTwoToC.Space)) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact210 fact211 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(FirstCountableTopology (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) ∧ (FirstCountableTopology (Circle × Circle)))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space))) fact196 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact210 fact211 fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic2 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : CountablyCompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic5 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (CountablyCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CountablyCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : CountablyCompactSpace (Circle × Circle) :=
  propLogic92 _ _ _ ((«conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)) : ((CountablyCompactSpace Circle) → (CompactSpace Circle) → (CountablyCompactSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (CountablyCompactSpace Circle) → (CountablyCompactSpace (Circle × Circle))))) fact102 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : CountablyCompactSpace (sp1) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (CountablyCompactSpace (sp1)) ↔ (CountablyCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (CountablyCompactSpace (Circle × Circle)))) fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(SeqCompactSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (SeqCompactSpace (Circle × Circle)))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(SequentialSpace (sp1)) :=
  propLogic6 (CountablyCompactSpace (sp1)) (SequentialSpace (sp1)) (SeqCompactSpace (sp1)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (sp1)) : SeqCompactSpace (sp1))) fact220 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (Finite TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic59 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (Finite TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space)) fact204 fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic37 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic37 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic10 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact211 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic68 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact210 fact211 fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic32 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space))) fact191 fact211 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h452 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h451 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h452 fact232
  exact h451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : TopologyByExample.DyadicSpace Circle :=
  propLogic15 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact102 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic65 (TopologyByExample.DyadicSpace Circle) (TopologyByExample.DyadicSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.DyadicSpace (Circle × Circle))) fact243 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : TopologyByExample.DyadicSpace (sp1) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact204 fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) fact205 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(PreconnectedSpace (sp1)) :=
  have _h472 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have h474 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h474
  have h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h475
  have _h473 : Nonempty (Circle × Circle) := inferInstance
  propLogic57 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : CompactSpace (sp1) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (CompactSpace (Circle × Circle)))) fact210 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : T2Space (sp1) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.CantorCubeTwoToC.Space) ∧ (T2Space (Circle × Circle)))) fact211 fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(SecondCountableTopology (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(Finite (sp3)) :=
  propLogic2 (Finite (sp3)) (SecondCountableTopology (sp3)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp3)) : SecondCountableTopology (sp3))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 (Countable TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(Countable (sp3)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)) : (Countable (sp3)) ↔ (Countable TopologyByExample.OpenLongRay))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : Cardinal.mk (sp3) = Cardinal.continuum :=
  propLogic14 (Cardinal.mk (sp3) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.one-point-compactification-cardinality-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk (sp3) = Cardinal.continuum)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk (sp3) ≤ Cardinal.continuum) (Cardinal.mk (sp3) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (sp3)) (h1 := h1) : Cardinal.mk (sp3) ≤ Cardinal.continuum)) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : CompactSpace (sp3) :=
  propLogic46 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (sp3)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h502 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h501 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h502 fact266
    exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T2Space (sp3) :=
  propLogic47 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (sp3)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (sp3)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (sp3))))) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic45 (Cardinal.mk (sp3) ≤ Cardinal.continuum) (CompactSpace (sp3)) (T2Space (sp3)) (TopologyByExample.WeightAtMostContinuum (sp3)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp3)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (sp3))) fact265 fact269 fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (sp3)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic2 (TopologicalSpace.MetrizableSpace (sp3)) (PerfectlyNormalSpace (sp3)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)) : PerfectlyNormalSpace (sp3))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(SequentialSpace (sp3)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic2 (FrechetUrysohnSpace (sp3)) (SequentialSpace (sp3)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp3)) : SequentialSpace (sp3))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(FirstCountableTopology (sp3)) :=
  propLogic2 (FirstCountableTopology (sp3)) (FrechetUrysohnSpace (sp3)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)) : FrechetUrysohnSpace (sp3))) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(TopologyByExample.CountablyTightSpace (sp3)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : TopologyByExample.RadialSpace (sp3) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : SeqCompactSpace (sp3) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (sp3))))) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : T1Space TopologyByExample.OpenLongRay :=
  propLogic14 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : T1Space (sp3) :=
  propLogic63 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (sp3)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic5 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)) : LocallyPathConnectedSpace TopologyByExample.OpenLongRay)) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic31 (DiscreteTopology TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact286 fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.TotallyPathDisconnectedSpace (sp3)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay)))) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic2 (TopologyByExample.SequentiallyDiscreteSpace (sp3)) (TopologyByExample.TotallyPathDisconnectedSpace (sp3)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp3)) : TopologyByExample.TotallyPathDisconnectedSpace (sp3))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic66 (TopologyByExample.HasNontrivialConvergentSequence (sp3)) (TopologyByExample.SequentiallyDiscreteSpace (sp3)) (T1Space (sp3)) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (sp3)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace (sp3))) fact284 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h538 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h537 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic14 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h538 fact266
    exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : CompletelyNormalSpace (sp3) :=
  propLogic61 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (sp3))))) fact293 fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic52 (CompletelyNormalSpace (sp3)) (TopologyByExample.ContainsBetaNat (sp3)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp3)) : ¬(CompletelyNormalSpace (sp3)))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (sp3)) (TopologyByExample.HereditarilySeparableSpace (sp3)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp3)) : TopologyByExample.CountablyTightSpace (sp3))) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic60 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact285 fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic14 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic28 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact302 fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (sp3)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic6 (PreconnectedSpace TopologyByExample.OpenLongRay) (ExtremallyDisconnected TopologyByExample.OpenLongRay) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)) : PreirreducibleSpace TopologyByExample.OpenLongRay)) fact302 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)) : ((ExtremallyDisconnected (sp3)) → (ExtremallyDisconnected TopologyByExample.OpenLongRay)))) fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic62 (CompactSpace (sp3)) (TopologyByExample.ContainsBetaNat (sp3)) (TopologyByExample.FSpace (sp3)) (Finite (sp3)) (T2Space (sp3)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp3)) (h4 := h4) : TopologyByExample.ContainsBetaNat (sp3))) fact265 fact269 fact259 fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.ArcConnectedSpace (sp3) := TopologyByExample.LongCircle.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic5 (TopologyByExample.ArcConnectedSpace (sp3)) (TopologyByExample.PathPreconnectedSpace (sp3)) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (sp3)) : TopologyByExample.PathPreconnectedSpace (sp3))) fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(LocallyPathConnectedSpace (sp3)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h568 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp3)) → (LocallyPathConnectedSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp3) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp3))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp3))
  have h565 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic11 (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (LocallyPathConnectedSpace (sp3)) (TopologyByExample.PathPreconnectedSpace (sp3)) h568 fact311 fact312
  exact h565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic0 (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp3)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp3)) : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (sp3)) (FrechetUrysohnSpace (sp3)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)) : FrechetUrysohnSpace (sp3))) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (sp3)) (TopologyByExample.EberleinCompactSpace (sp3)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp3)) : TopologyByExample.CorsonCompactSpace (sp3))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : PreconnectedSpace (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (sp3))))) fact318 fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic2 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(SecondCountableTopology (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.LongRay)))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(Finite (sp4)) :=
  propLogic2 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic2 (Countable TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(Countable (sp4)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)) : (Countable (sp4)) ↔ (Countable TopologyByExample.LongRay))) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : Cardinal.mk (sp4) = Cardinal.continuum :=
  propLogic14 (Cardinal.mk (sp4) = Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.one-point-compactification-cardinality-c» (X := (TopologyByExample.LongRay)) (h1 := h1) : Cardinal.mk (sp4) = Cardinal.continuum)) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk (sp4) ≤ Cardinal.continuum) (Cardinal.mk (sp4) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (sp4)) (h1 := h1) : Cardinal.mk (sp4) ≤ Cardinal.continuum)) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : CompactSpace (sp4) :=
  propLogic46 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)) : ((CompactSpace (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h600 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h599 : T2Space TopologyByExample.LongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h600 fact331
    exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : T2Space (sp4) :=
  propLogic47 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)) : ((T2Space (sp4)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (sp4)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (sp4))))) fact332 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic45 (Cardinal.mk (sp4) ≤ Cardinal.continuum) (CompactSpace (sp4)) (T2Space (sp4)) (TopologyByExample.WeightAtMostContinuum (sp4)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp4)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (sp4))) fact330 fact334 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.LongRay)))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic2 (TopologicalSpace.MetrizableSpace (sp4)) (PerfectlyNormalSpace (sp4)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (sp4)) : PerfectlyNormalSpace (sp4))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LongRay))) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(SequentialSpace (sp4)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic2 (FrechetUrysohnSpace (sp4)) (SequentialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp4)) : SequentialSpace (sp4))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(FirstCountableTopology (sp4)) :=
  propLogic2 (FirstCountableTopology (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.RadialSpace (sp4) := by
  first
  | infer_instance
  |
    have h617 : (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp4)) := by
      clear * - 
      let X : Type _ := sp4
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp4))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp4))
    have h616 : TopologyByExample.RadialSpace (sp4) := propLogic5 (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (TopologyByExample.RadialSpace (sp4)) h617 fact344
    exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic49 (TopologyByExample.CountablyTightSpace (sp4)) (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact345 fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : SeqCompactSpace (sp4) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)) : ((FirstCountableTopology TopologyByExample.LongRay) → (SeqCompactSpace (sp4))))) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : T1Space TopologyByExample.LongRay :=
  propLogic14 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)) : T1Space TopologyByExample.LongRay)) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : T1Space (sp4) :=
  propLogic63 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)) : (T1Space (sp4)) ↔ (T1Space TopologyByExample.LongRay))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic5 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (LocallyPathConnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)) : LocallyPathConnectedSpace TopologyByExample.LongRay)) fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)) : PerfectlyNormalSpace TopologyByExample.LongRay)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 (DiscreteTopology TopologyByExample.LongRay) (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.MetrizableSpace TopologyByExample.LongRay)) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic31 (DiscreteTopology TopologyByExample.LongRay) (LocallyPathConnectedSpace TopologyByExample.LongRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)) : DiscreteTopology TopologyByExample.LongRay)) fact352 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.TotallyPathDisconnectedSpace (sp4)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic2 (TopologyByExample.SequentiallyDiscreteSpace (sp4)) (TopologyByExample.TotallyPathDisconnectedSpace (sp4)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp4)) : TopologyByExample.TotallyPathDisconnectedSpace (sp4))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic66 (TopologyByExample.HasNontrivialConvergentSequence (sp4)) (TopologyByExample.SequentiallyDiscreteSpace (sp4)) (T1Space (sp4)) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (sp4)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace (sp4))) fact350 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h642 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h641 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic14 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) h642 fact331
    exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : CompletelyNormalSpace (sp4) :=
  propLogic61 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)) : ((CompletelyNormalSpace TopologyByExample.LongRay) → (T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (CompletelyNormalSpace (sp4))))) fact359 fact332 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic52 (CompletelyNormalSpace (sp4)) (TopologyByExample.ContainsBetaNat (sp4)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp4)) : ¬(CompletelyNormalSpace (sp4)))) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic14 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)) : CountablyCompactSpace TopologyByExample.LongRay)) fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic31 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact363 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp4)) → (ParacompactSpace TopologyByExample.LongRay)))) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic60 (DiscreteTopology TopologyByExample.LongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (TopologyByExample.ScatteredSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)) : DiscreteTopology TopologyByExample.LongRay)) fact351 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LongRay))) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic14 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)) : PreconnectedSpace TopologyByExample.LongRay)) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 (IndiscreteTopology TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)) : PerfectlyNormalSpace TopologyByExample.LongRay)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic28 (PreconnectedSpace TopologyByExample.LongRay) (IndiscreteTopology TopologyByExample.LongRay) (ZeroDimensionalSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)) : IndiscreteTopology TopologyByExample.LongRay)) fact371 fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)) : ((ZeroDimensionalSpace (sp4)) → (ZeroDimensionalSpace TopologyByExample.LongRay)))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic6 (PreconnectedSpace TopologyByExample.LongRay) (ExtremallyDisconnected TopologyByExample.LongRay) (PreirreducibleSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)) : PreirreducibleSpace TopologyByExample.LongRay)) fact371 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic19 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)) : ((ExtremallyDisconnected (sp4)) → (ExtremallyDisconnected TopologyByExample.LongRay)))) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic62 (CompactSpace (sp4)) (TopologyByExample.ContainsBetaNat (sp4)) (TopologyByExample.FSpace (sp4)) (Finite (sp4)) (T2Space (sp4)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp4)) (h4 := h4) : TopologyByExample.ContainsBetaNat (sp4))) fact330 fact334 fact324 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic0 (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp4)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp4)) : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (sp4)) (TopologyByExample.EberleinCompactSpace (sp4)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp4)) : TopologyByExample.CorsonCompactSpace (sp4))) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : PreconnectedSpace (sp4) :=
  propLogic90 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)) : ((PreconnectedSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) ∨ (PreconnectedSpace (sp4))))) fact364 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic2 (Finite TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)) : SecondCountableTopology TopologyByExample.AlexandroffSquare)) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) : ∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic2 (Countable TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum)) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic45 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare)) fact391 fact392 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic14 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare)) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare)) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (SequentialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)) : SequentialSpace TopologyByExample.AlexandroffSquare)) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogic14 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) (SequentialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare)) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare)) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic25 (Finite TopologyByExample.AlexandroffSquare) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare)) fact401 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic27 (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) : ¬(SeqCompactSpace TopologyByExample.AlexandroffSquare))) fact392 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact392 fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic2 (DiscreteTopology TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic0 (DiscreteTopology TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)) : DiscreteTopology TopologyByExample.AlexandroffSquare)) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic36 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)) : Subsingleton TopologyByExample.AlexandroffSquare)) fact408 fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare)) fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic14 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)) : PreconnectedSpace TopologyByExample.AlexandroffSquare)) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic2 (IndiscreteTopology TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) : PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic28 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (IndiscreteTopology TopologyByExample.AlexandroffSquare) (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)) : IndiscreteTopology TopologyByExample.AlexandroffSquare)) fact414 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (PreirreducibleSpace TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.AlexandroffSquare)) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogic6 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (ExtremallyDisconnected TopologyByExample.AlexandroffSquare) (PreirreducibleSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.AlexandroffSquare)) : PreirreducibleSpace TopologyByExample.AlexandroffSquare)) fact414 fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic62 (CompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) (Finite TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) fact391 fact392 fact385 fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h736 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h735 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) h736 fact404
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)) : ∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic2 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h745 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h744 : CompactSpace TopologyByExample.DoubleArrow := propLogic14 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h745 fact427
    exact h744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : T2Space TopologyByExample.DoubleArrow :=
  propLogic14 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic45 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact428 fact430 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact432 fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic14 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic5 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h760 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h759 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h760 fact427
    exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h761 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h758 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic12 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h761 fact438 fact432
    exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic14 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h768 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h765 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic13 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h768 fact438 fact442
    exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : T1Space TopologyByExample.DoubleArrow :=
  propLogic14 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic2 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic60 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact437 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic66 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow)) fact444 fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic52 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic12 (RegularSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)) : RegularSpace TopologyByExample.DoubleArrow)) fact430 fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic41 (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (PerfectlyNormalSpace TopologyByExample.DoubleArrow) (RegularSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) : PerfectlyNormalSpace TopologyByExample.DoubleArrow)) fact450 fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow :=
  propLogic15 (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (RegularSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)) fact451 fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h788 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h787 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic14 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h788 fact438
    exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic60 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)) : Countable TopologyByExample.DoubleArrow)) fact451 fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic14 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact430 fact456 fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic62 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) fact428 fact430 fact423 fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic2 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.FSpace TopologyByExample.DoubleArrow)) fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic69 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact435 fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact434 fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact432 fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h806 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h805 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic96 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h806 fact432 fact438 fact422
  exact h805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(Subsingleton unitInterval) :=
  propLogic0 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(Countable unitInterval) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace unitInterval) (Countable unitInterval) (Subsingleton unitInterval) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact465 fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : T2Space unitInterval :=
  propLogic5 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : FirstCountableTopology unitInterval :=
  propLogic14 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic58 (Cardinal.mk unitInterval ≤ Cardinal.continuum) (CompactSpace unitInterval) (FirstCountableTopology unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)) : Cardinal.mk unitInterval ≤ Cardinal.continuum)) fact468 fact470 fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : CountablyCompactSpace unitInterval :=
  propLogic5 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic5 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : SecondCountableTopology unitInterval :=
  propLogic15 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) fact473 fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic5 (SecondCountableTopology unitInterval) (TopologyByExample.WeightAtMostContinuum unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)) : TopologyByExample.WeightAtMostContinuum unitInterval)) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic5 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic15 (CompactSpace unitInterval) (TopologyByExample.DyadicSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)) : TopologyByExample.DyadicSpace unitInterval)) fact468 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic14 (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace unitInterval) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (unitInterval)) : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : FrechetUrysohnSpace unitInterval :=
  propLogic5 (FirstCountableTopology unitInterval) (FrechetUrysohnSpace unitInterval) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)) : FrechetUrysohnSpace unitInterval)) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : SequentialSpace unitInterval :=
  propLogic5 (FrechetUrysohnSpace unitInterval) (SequentialSpace unitInterval) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)) : SequentialSpace unitInterval)) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic14 (TopologyByExample.HereditarilySeparableSpace unitInterval) (SecondCountableTopology unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)) : TopologyByExample.HereditarilySeparableSpace unitInterval)) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic14 (TopologyByExample.CountablyTightSpace unitInterval) (TopologyByExample.HereditarilySeparableSpace unitInterval) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)) : TopologyByExample.CountablyTightSpace unitInterval)) fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h840 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h839 : TopologyByExample.RadialSpace unitInterval := propLogic5 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h840 fact484
    exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h842 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h841 : SeqCompactSpace unitInterval := propLogic13 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h842 fact484 fact473
    exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic59 (TopologyByExample.DyadicSpace unitInterval) (Finite unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence unitInterval)) fact478 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h847 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h846 : CompletelyNormalSpace unitInterval := propLogic14 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h847 fact484
    exact h846
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic52 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : PerfectlyNormalSpace unitInterval :=
  propLogic5 (TopologicalSpace.MetrizableSpace unitInterval) (PerfectlyNormalSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)) : PerfectlyNormalSpace unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic14 (TopologyByExample.HereditarilyParacompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)) : TopologyByExample.HereditarilyParacompactSpace unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(DiscreteTopology unitInterval) :=
  propLogic6 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact468 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic60 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact492 fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic5 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : PreconnectedSpace unitInterval :=
  propLogic14 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic11 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact470 fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(IndiscreteTopology unitInterval) :=
  propLogic0 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic28 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact496 fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic6 (PreconnectedSpace unitInterval) (ExtremallyDisconnected unitInterval) (PreirreducibleSpace unitInterval) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact496 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : RegularSpace unitInterval :=
  propLogic5 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (unitInterval)) : RegularSpace unitInterval)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic5 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)) : WeaklyLocallyCompactSpace unitInterval)) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : CompletelyRegularSpace unitInterval :=
  propLogic12 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)) : CompletelyRegularSpace unitInterval)) fact501 fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic32 (CompletelyRegularSpace unitInterval) (TopologyByExample.FSpace unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)) : ¬(TopologyByExample.HasNontrivialConvergentSequence unitInterval))) fact503 fact470 fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic15 (CompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)) : TopologyByExample.EberleinCompactSpace unitInterval)) fact468 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic14 (TopologyByExample.CorsonCompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)) : TopologyByExample.CorsonCompactSpace unitInterval)) fact505
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact4, fact6, fact14, fact16, fact18, fact5, fact19, fact21, fact25, fact31, fact33, fact24, fact30, fact41, fact42, fact47, fact50, fact51, fact53, fact60, fact61, fact63, fact65, fact66, fact67, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact4) (dec_false fact6) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact5) (dec_false fact19) (dec_false fact21) (dec_false fact25) (dec_false fact31) (dec_false fact33) (dec_false fact24) (dec_false fact30) (dec_false fact41) (dec_true fact42) (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact53) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact74) (dec_false fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact77, fact78⟩, realises1⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact82, fact91, fact93, fact94, fact97, fact90, fact100, fact101, fact108, fact109, fact119, fact125, fact131, fact134, fact141, fact144, fact147, fact151, fact153, fact159, fact168, fact171, fact176, fact177, fact179, fact181, fact107, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact82) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact97) (dec_false fact90) (dec_false fact100) (dec_false fact101) (dec_true fact108) (dec_true fact109) (dec_true fact119) (dec_true fact125) (dec_true fact131) (dec_true fact134) (dec_false fact141) (dec_false fact144) (dec_true fact147) (dec_true fact151) (dec_false fact153) (dec_false fact159) (dec_false fact168) (dec_false fact171) (dec_false fact176) (dec_false fact177) (dec_false fact179) (dec_true fact181) (dec_true fact107) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact184, fact185⟩, realises22⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact189, fact195, fact198, fact199, fact203, fact194, fact209, fact213, fact217, fact222, fact224, fact216, fact221, fact227, fact228, fact229, fact231, fact232, fact234, fact236, fact237, fact240, fact241, fact242, fact245, fact247, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact189) (dec_false fact195) (dec_false fact198) (dec_false fact199) (dec_false fact203) (dec_false fact194) (dec_true fact209) (dec_false fact213) (dec_false fact217) (dec_false fact222) (dec_false fact224) (dec_false fact216) (dec_false fact221) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact231) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact245) (dec_false fact247) (dec_false fact251) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact253, fact254⟩, realises27⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact259, fact261, fact264, fact270, fact273, fact274, fact275, fact278, fact277, fact276, fact279, fact280, fact282, fact292, fact295, fact272, fact297, fact294, fact298, fact300, fact305, fact308, fact309, fact313, fact314, fact316, fact315, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact259) (dec_false fact261) (dec_true fact264) (dec_true fact270) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact278) (dec_false fact277) (dec_false fact276) (dec_false fact279) (dec_true fact280) (dec_true fact282) (dec_true fact292) (dec_false fact295) (dec_false fact272) (dec_false fact297) (dec_true fact294) (dec_false fact298) (dec_false fact300) (dec_false fact305) (dec_false fact308) (dec_false fact309) (dec_false fact313) (dec_false fact314) (dec_false fact316) (dec_false fact315) (dec_true fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact265, fact269⟩, realises51⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact324, fact326, fact329, fact335, fact338, fact339, fact340, fact343, fact342, fact341, fact346, fact345, fact348, fact358, fact361, fact337, fact366, fact360, fact367, fact369, fact374, fact377, fact378, fact344, fact379, fact381, fact380, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact324) (dec_false fact326) (dec_true fact329) (dec_true fact335) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact343) (dec_false fact342) (dec_false fact341) (dec_false fact346) (dec_true fact345) (dec_true fact348) (dec_true fact358) (dec_false fact361) (dec_false fact337) (dec_false fact366) (dec_true fact360) (dec_false fact367) (dec_false fact369) (dec_false fact374) (dec_false fact377) (dec_false fact378) (dec_true fact344) (dec_false fact379) (dec_false fact381) (dec_false fact380) (dec_true fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact330, fact334⟩, realises52⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨fact385, fact388, fact390, fact393, fact394, fact387, fact386, fact383, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact405, fact406, fact404, fact407, fact412, fact416, fact418, fact419, fact420, fact421, fact395, fact396, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false fact385) (dec_false fact388) (dec_true fact390) (dec_true fact393) (dec_false fact394) (dec_false fact387) (dec_false fact386) (dec_false fact383) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402) (dec_false fact403) (dec_false fact405) (dec_false fact406) (dec_false fact404) (dec_false fact407) (dec_false fact412) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact395) (dec_true fact396) (dec_true fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨fact391, fact392⟩, realises57⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨fact423, fact424, fact426, fact431, fact433, fact432, fact434, fact435, fact436, fact437, fact440, fact441, fact443, fact447, fact448, fact452, fact453, fact454, fact439, fact455, fact457, fact459, fact458, fact438, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false fact423) (dec_false fact424) (dec_true fact426) (dec_true fact431) (dec_false fact433) (dec_true fact432) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_true fact437) (dec_true fact440) (dec_true fact441) (dec_true fact443) (dec_true fact447) (dec_false fact448) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_true fact439) (dec_false fact455) (dec_true fact457) (dec_false fact459) (dec_false fact458) (dec_true fact438) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨fact428, fact430⟩, realises75⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact464, fact467, fact472, fact476, fact469, fact477, fact479, fact471, fact480, fact481, fact483, fact485, fact486, fact487, fact489, fact490, fact491, fact488, fact482, fact494, fact499, fact500, fact504, fact484, fact478, fact505, fact506, fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact464) (dec_false fact467) (dec_true fact472) (dec_true fact476) (dec_true fact469) (dec_true fact477) (dec_true fact479) (dec_true fact471) (dec_true fact480) (dec_true fact481) (dec_true fact483) (dec_true fact485) (dec_true fact486) (dec_true fact487) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_true fact488) (dec_true fact482) (dec_false fact494) (dec_false fact499) (dec_false fact500) (dec_false fact504) (dec_true fact484) (dec_true fact478) (dec_true fact505) (dec_true fact506) (dec_true fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact468, fact470⟩, realises77⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
