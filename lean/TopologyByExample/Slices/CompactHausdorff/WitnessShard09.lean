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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Torus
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
public import TopologyByExample.Theorems.HasClosedPoint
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6 fact7 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) fact6 fact7 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic16 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic18 (CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact13 fact15 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact12 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact17 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic7 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact13 fact6 fact7 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact21 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact20 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6 fact7 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact20 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact7 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact31 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact30 fact7 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact31 fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := by
  have h64 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineHighWeightRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
  have h63 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) h64 fact27
  exact h63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact48 fact45 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact45 fact47 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact48 fact45 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact48 fact45 fact46 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic62 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact48 fact45 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact58 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact60 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact63 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact66 fact45 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic51 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact58 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact45 fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact70 fact45 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h126 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h125 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h126 fact56 fact52
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact67 fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic0 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)) : SecondCountableTopology TopologyByExample.Helly.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(Finite (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Finite (sp3)) ↔ (Finite TopologyByExample.Helly.Space) ∧ (Finite (OnePoint TopologyByExample.OpenLongRay)))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) : (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum))) fact86 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact91 fact92 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h163 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h162 : T2Space TopologyByExample.OpenLongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h163 fact95
    exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact96 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic49 (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) fact94 fact98 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)))) fact93 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : T1Space TopologyByExample.OpenLongRay :=
  propLogic17 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic12 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)) : ParacompactSpace TopologyByExample.OpenLongRay)) fact108 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic52 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay)))) fact107 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(FirstCountableTopology (sp3)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(SequentialSpace (sp3)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)))) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.RadialSpace (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact121 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact124 fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : SeqCompactSpace (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact126 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : T1Space TopologyByExample.Helly.Space :=
  propLogic17 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic31 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Countable TopologyByExample.Helly.Space)) fact132 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic31 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)) : DiscreteTopology TopologyByExample.Helly.Space)) fact124 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space)) fact130 fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h229 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h228 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic17 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h229 fact95
    exact h228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic73 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact139 fact96 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact138 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.Helly.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact92 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.Helly.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic63 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)) : Countable TopologyByExample.Helly.Space)) fact91 fact92 fact119 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)))) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space)) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)) : LocallyConnectedSpace TopologyByExample.Helly.Space)) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact152 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.Helly.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic15 (RegularSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)) : RegularSpace TopologyByExample.Helly.Space)) fact92 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic35 (PreirreducibleSpace TopologyByExample.Helly.Space) (IndiscreteTopology TopologyByExample.Helly.Space) (RegularSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space)) : IndiscreteTopology TopologyByExample.Helly.Space)) fact159 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.Helly.Space) (ExtremallyDisconnected TopologyByExample.Helly.Space) (PreirreducibleSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space)) : PreirreducibleSpace TopologyByExample.Helly.Space)) fact157 fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.Helly.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic36 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) fact91 fact92 fact78 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h277 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h276 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h277 fact101
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((CompactSpace TopologyByExample.Helly.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)))) fact91 fact94 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact119 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact132 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact131 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(PreconnectedSpace (sp3)) :=
  have _h292 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h293 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : CompactSpace (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact91 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : T2Space (sp3) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.Helly.Space) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)))) fact92 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h302 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space)) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h307 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(SecondCountableTopology (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology TopologyByExample.Helly.Space) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (sp1)) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(Finite (sp1)) :=
  propLogic0 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic116 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic156 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (sp1) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (sp1) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (sp1) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)))) fact177 fact179 fact86 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic157 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (sp1)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (sp1)) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact93 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic158 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact177 fact179 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(FirstCountableTopology (sp1)) :=
  propLogic158 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology TopologyByExample.Helly.Space) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (sp1)) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic158 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace TopologyByExample.Helly.Space) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (sp1)) → (FrechetUrysohnSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (sp1)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(SequentialSpace (sp1)) :=
  propLogic116 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace TopologyByExample.Helly.Space) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (sp1)) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic158 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : TopologyByExample.RadialSpace (sp1) :=
  propLogic157 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact121 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : SeqCompactSpace (sp1) :=
  propLogic157 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace TopologyByExample.Helly.Space) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (sp1)) → (SeqCompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (sp1)) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact126 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic159 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic160 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact138 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.Helly.Space) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic161 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace TopologyByExample.Helly.Space) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (sp1)) → (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (sp1)) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.Helly.Space) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (sp1)) → (ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (sp1)) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : T2Space (sp1) :=
  propLogic157 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.Helly.Space) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (sp1)) → (T2Space TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (sp1)) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact92 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.Helly.Space) (DiscreteTopology TopologyByExample.Helly.Space) (TotallyDisconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)) : DiscreteTopology TopologyByExample.Helly.Space)) fact157 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.Helly.Space) (TotallySeparatedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)) : TotallyDisconnectedSpace TopologyByExample.Helly.Space)) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic155 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace TopologyByExample.Helly.Space) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (sp1)) → (TotallySeparatedSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (sp1)) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic75 (ExtremallyDisconnected (sp1)) (T2Space (sp1)) (TotallySeparatedSpace (sp1)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)) : TotallySeparatedSpace (sp1))) fact202 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic162 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h364 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h363 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h364 fact198
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic2 (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp1)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp1)) : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic161 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (sp1)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (sp1)) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic161 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (sp1)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (sp1)) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic60 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact213 fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : PreconnectedSpace (sp1) :=
  propLogic156 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace TopologyByExample.Helly.Space) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (sp1)) → (PreconnectedSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (sp1)) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact157 fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : CompactSpace (sp1) :=
  propLogic156 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace TopologyByExample.Helly.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (sp1)) → (CompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (sp1)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact177 fact179 fact91 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(SecondCountableTopology (sp0)) :=
  have _h385 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.ConeLexicographicSquare)))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (Countable TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(Countable (sp0)) :=
  have _h391 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h392 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (Countable (sp0)) ↔ (Countable TopologyByExample.ConeLexicographicSquare) ∧ (Countable (sp4)))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum)) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp0) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk (sp4) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp0) ≤ Cardinal.continuum)) fact226 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic49 (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare)) fact230 fact231 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact233 fact234 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp0)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) (TopologyByExample.WeightAtMostContinuum (sp4)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : TopologyByExample.WeightAtMostContinuum (sp0))) fact232 fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h413 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h414 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologicalSpace.MetrizableSpace (sp4)))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h417 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)))) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h420 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(FirstCountableTopology (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(FirstCountableTopology (sp0)) :=
  have _h427 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((FirstCountableTopology (sp0)) → (FirstCountableTopology (sp4))))) fact247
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
  propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact250 fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.RadialSpace (sp4)) → (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h437 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h438 : Nonempty (sp4) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare)) ∧ ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (sp4))))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic0 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : SequentialSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.FranklinCompact.Space))) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : SequentialSpace (sp0) :=
  propLogic133 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((SequentialSpace TopologyByExample.ConeLexicographicSquare) → (CompactSpace (sp4)) → (T2Space (sp4)) → (FirstCountableTopology (sp4)) → (SequentialSpace (sp0))) ∧ ((CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) → (SequentialSpace (sp4)) → (SequentialSpace (sp0))))) fact230 fact231 fact255 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare)) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)) : SequentialSpace TopologyByExample.ConeLexicographicSquare)) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare)) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic138 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4))) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)))) fact233 fact234 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic118 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((CompactSpace (sp4)) → (T2Space (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace (sp0))))) fact230 fact231 fact260 fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.ConeLexicographicSquare) (CountablyCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare)) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : SeqCompactSpace TopologyByExample.ConeLexicographicSquare)) fact259 fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic62 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact233 fact234 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : SeqCompactSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : SeqCompactSpace (sp0) :=
  propLogic15 (SeqCompactSpace (sp0)) (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) (SeqCompactSpace (sp4)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : SeqCompactSpace (sp0))) fact264 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic17 (T1Space TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)) : T1Space TopologyByExample.ConeLexicographicSquare)) fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)) fact270 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (DiscreteTopology TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic31 (DiscreteTopology TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) : DiscreteTopology TopologyByExample.ConeLexicographicSquare)) fact259 fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) (T1Space TopologyByExample.ConeLexicographicSquare) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare)) fact269 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h476 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h477 : Nonempty (sp4) := inferInstance
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∨ (TopologyByExample.HasNontrivialConvergentSequence (sp4))))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : T2Space (sp4) :=
  propLogic11 (T2Space TopologyByExample.FranklinCompact.Space) (T2Space (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)) : T2Space (sp4))) fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T2Space (sp0) :=
  propLogic15 (T2Space (sp0)) (T2Space TopologyByExample.ConeLexicographicSquare) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : T2Space (sp0))) fact231 fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp0)) (SeqCompactSpace (sp0)) (T2Space (sp0)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)) : ¬(SeqCompactSpace (sp0)))) fact278 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h486 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)))) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact231 fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h491 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h492 : Nonempty (sp4) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (sp4))))) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h495 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)))) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h500 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h501 : Nonempty (sp4) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (sp4))))) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.ConeLexicographicSquare) (ParacompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) : ParacompactSpace TopologyByExample.ConeLexicographicSquare)) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 (ParacompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) fact286 fact231 fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h508 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h509 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.ScatteredSpace (sp4)))) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h512 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h513 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) ∧ (ZeroDimensionalSpace (sp4)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare)) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic17 (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)) : PreconnectedSpace TopologyByExample.ConeLexicographicSquare)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)) : ∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) (PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)) : PreirreducibleSpace TopologyByExample.ConeLexicographicSquare)) fact292 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h524 : Nonempty (sp4) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((ExtremallyDisconnected (sp0)) → (ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (Finite TopologyByExample.ConeLexicographicSquare) (SecondCountableTopology TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) : SecondCountableTopology TopologyByExample.ConeLexicographicSquare)) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic34 (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic36 (CompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) (TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) (Finite TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) fact230 fact231 fact296 fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h533 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h534 : Nonempty (sp4) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (sp4))))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h538 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h537 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) h538 fact238
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h539 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h540 : Nonempty (sp4) := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : ((CompactSpace TopologyByExample.ConeLexicographicSquare) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ ((CompactSpace (sp4)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)))) fact230 fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)) : ∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h545 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h546 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.DyadicSpace (sp4)))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h551 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h552 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.EberleinCompactSpace (sp4)))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h555 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h556 : Nonempty (sp4) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CorsonCompactSpace (sp4)))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : PreconnectedSpace (sp4) :=
  propLogic17 (PreconnectedSpace (sp4)) (TopologyByExample.PathPreconnectedSpace (sp4)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp4)) : PreconnectedSpace (sp4))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : PreconnectedSpace (sp0) :=
  propLogic15 (PreconnectedSpace (sp0)) (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (PreconnectedSpace (sp4)) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : PreconnectedSpace (sp0))) fact292 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : CompactSpace (sp4) :=
  have _h566 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic11 (CompactSpace TopologyByExample.FranklinCompact.Space) (CompactSpace (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)) : CompactSpace (sp4))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : CompactSpace (sp0) :=
  propLogic15 (CompactSpace (sp0)) (CompactSpace TopologyByExample.ConeLexicographicSquare) (CompactSpace (sp4)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (sp4)) : CompactSpace (sp0))) fact230 fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(SecondCountableTopology (sp2)) :=
  have _h575 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space)))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Countable (sp2)) :=
  have _h581 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h582 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Countable (sp2)) ↔ (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (Countable TopologyByExample.FranklinCompact.Space))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum)) fact322 fact323 fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp2) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp2) ≤ Cardinal.continuum)) fact325 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322 fact323 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp2)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.WeightAtMostContinuum (sp2))) fact327 fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h603 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h604 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h607 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologicalSpace.SeparableSpace (sp2)) → (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h610 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(FirstCountableTopology (sp2)) :=
  have _h613 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space)))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h617 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h618 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic0 (FrechetUrysohnSpace (sp2)) (TopologyByExample.RadialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)) : TopologyByExample.RadialSpace (sp2))) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : SequentialSpace (sp2) :=
  propLogic133 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp2))) ∧ ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) → (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) → (SequentialSpace TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp2))))) fact322 fact323 fact324 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic118 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))))) fact322 fact323 fact340 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic61 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact342 fact322 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : SeqCompactSpace (sp2) :=
  propLogic15 (SeqCompactSpace (sp2)) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace (sp2))) fact343 fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic25 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space)) fact343 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h642 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h643 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : T2Space (sp2) :=
  propLogic15 (T2Space (sp2)) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : T2Space (sp2))) fact323 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp2)) (SeqCompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)) : ¬(SeqCompactSpace (sp2)))) fact348 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact351 fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h658 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)))) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact234 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h663 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h664 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(CompletelyNormalSpace (sp2)) :=
  have _h667 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyNormalSpace (sp2)) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h672 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h673 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic63 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322 fact323 fact324 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h678 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h679 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) : ParacompactSpace TopologyByExample.FranklinCompact.Space)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space)) fact364 fact234 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ZeroDimensionalSpace (sp2) :=
  propLogic15 (ZeroDimensionalSpace (sp2)) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace (sp2))) fact363 fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic51 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) fact343 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact323 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h692 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((ExtremallyDisconnected (sp2)) → (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)))) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space))) fact370 fact323 fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h699 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h700 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h703 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h704 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact322 fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h707 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h708 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact233 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact377 fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h717 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h718 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h723 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h724 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact363 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(PreconnectedSpace (sp2)) :=
  have _h733 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h734 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PreconnectedSpace (sp2)) ↔ (PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (PreconnectedSpace TopologyByExample.FranklinCompact.Space))) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : CompactSpace (sp2) :=
  propLogic15 (CompactSpace (sp2)) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (CompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : CompactSpace (sp2))) fact322 fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(SecondCountableTopology (sp5)) :=
  have h743 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h743
  have h744 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h744
  have _h742 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (Countable TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(Countable (sp5)) :=
  have _h752 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h754 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h754
  have h755 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h755
  have _h753 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (Countable (sp5)) ↔ (Countable TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (Countable (Circle × Circle)))) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact398 fact400 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic121 (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum)) fact402 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk (sp5) ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp5) ≤ Cardinal.continuum)) fact397 fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space)) fact406 fact407 fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact409 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic121 (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.WeightAtMostContinuum (Circle × Circle))) fact412 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp5)) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : TopologyByExample.WeightAtMostContinuum (sp5))) fact408 fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h788 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h790 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h790
  have h791 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h791
  have _h789 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have h795 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h795
  have h796 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h796
  have _h794 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologicalSpace.SeparableSpace (sp5)) → (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h800 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h800
  have h801 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h801
  have _h799 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(FirstCountableTopology (sp5)) :=
  have h805 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h805
  have h806 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h806
  have _h804 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((FirstCountableTopology (sp5)) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact398 fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic121 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact421 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic97 (TopologyByExample.CorsonCompactSpace (sp5)) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : TopologyByExample.CorsonCompactSpace (sp5))) fact405 fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : FrechetUrysohnSpace (sp5) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp5)) (FrechetUrysohnSpace (sp5)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)) : FrechetUrysohnSpace (sp5))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : CompactSpace (Circle × Circle) :=
  propLogic121 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact398 fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : T2Space (Circle × Circle) :=
  propLogic121 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact400 fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : FirstCountableTopology (Circle × Circle) :=
  propLogic121 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact401 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : SequentialSpace (sp5) :=
  propLogic163 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (CompactSpace (Circle × Circle)) → (T2Space (Circle × Circle)) → (FirstCountableTopology (Circle × Circle)) → (SequentialSpace (sp5))) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) → (SequentialSpace (Circle × Circle)) → (SequentialSpace (sp5))))) fact426 fact427 fact428 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic124 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))))) fact398 fact400 fact433 fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (Circle × Circle)) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace (Circle × Circle)) → (T2Space (Circle × Circle)) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (Circle × Circle)) → (TopologyByExample.CountablyTightSpace (sp5))))) fact406 fact407 fact431 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : TopologyByExample.RadialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact426 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact440 fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : SeqCompactSpace (Circle × Circle) :=
  propLogic121 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact441 fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : SeqCompactSpace (sp5) :=
  propLogic97 (SeqCompactSpace (sp5)) (SeqCompactSpace (Circle × Circle)) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : SeqCompactSpace (sp5))) fact438 fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T1Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic51 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact425 fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact444 fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h865 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h867 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h867
  have h868 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h868
  have _h866 : Nonempty (Circle × Circle) := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : T2Space (sp5) :=
  propLogic97 (T2Space (sp5)) (T2Space (Circle × Circle)) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : T2Space (sp5))) fact407 fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact450 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact437 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(PerfectlyNormalSpace (sp5)) :=
  have h878 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h878
  have h879 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h879
  have _h877 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : T1Space Circle :=
  propLogic17 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : T1Space (Circle × Circle) :=
  propLogic121 (T1Space Circle) (T1Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)) : T1Space (Circle × Circle))) fact454 fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact398 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h890 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic108 _ _ ((«conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)) : ((DiscreteTopology (Circle × Circle)) → (DiscreteTopology Circle)))) fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic132 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((T1Space (Circle × Circle)) → (FirstCountableTopology (Circle × Circle)) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (DiscreteTopology (Circle × Circle))) ∧ ((T1Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace (Circle × Circle)) ∨ (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact452 fact455 fact429 fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic21 (CompletelyNormalSpace (sp5)) (TopologyByExample.HereditarilyParacompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)) : CompletelyNormalSpace (sp5))) fact450 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h897 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h899 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h899
  have h900 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h900
  have _h898 : Nonempty (Circle × Circle) := inferInstance
  propLogic102 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (Circle × Circle))))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h903 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h905 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h905
  have h906 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h906
  have _h904 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(PreirreducibleSpace Circle) :=
  propLogic35 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact400 fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(IndiscreteTopology Circle) :=
  propLogic2 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic5 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact466 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h922 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h923 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic122 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h925 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h927 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h927
  have h928 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h928
  have _h926 : Nonempty (Circle × Circle) := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact407 fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(ExtremallyDisconnected (sp5)) :=
  have h934 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h934
  have h935 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h935
  have _h933 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (Finite TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ¬(Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic36 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) (Finite TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) fact406 fact407 fact475 fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h944 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h946 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h946
  have h947 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h947
  have _h945 : Nonempty (Circle × Circle) := inferInstance
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (Circle × Circle))))) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h951 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h950 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic92 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) h951 fact405 fact415
  exact h950
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h952 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h954 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h954
  have h955 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h955
  have _h953 : Nonempty (Circle × Circle) := inferInstance
  propLogic107 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ ((CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact406 fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h960 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h962 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h962
  have h963 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h963
  have _h961 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h966 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h968 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h968
  have h969 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h969
  have _h967 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact485 fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(PreconnectedSpace (sp5)) :=
  have _h976 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h978 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h978
  have h979 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h979
  have _h977 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (PreconnectedSpace (Circle × Circle)))) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : CompactSpace (sp5) :=
  propLogic97 (CompactSpace (sp5)) (CompactSpace (Circle × Circle)) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : CompactSpace (sp5))) fact406 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(SecondCountableTopology (sp6)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ConcentricCircles)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.ConcentricCircles)))) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ConcentricCircles)) : (TopologicalSpace.SeparableSpace (sp6)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles))) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(Countable (sp6)) :=
  propLogic0 (Countable (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp6)) : TopologicalSpace.SeparableSpace (sp6))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1) : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum)) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) : (Cardinal.mk (sp6) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum))) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic49 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles)) fact500 fact501 fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) : (TopologyByExample.WeightAtMostContinuum (sp6)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles))) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) fact500 fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ConcentricCircles)) : ((TopologicalSpace.MetrizableSpace (sp6)) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles)))) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : FirstCountableTopology (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ConcentricCircles)) : (FirstCountableTopology (sp6)) ↔ (FirstCountableTopology TopologyByExample.ConcentricCircles))) fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : FrechetUrysohnSpace (sp6) :=
  propLogic11 (FirstCountableTopology (sp6)) (FrechetUrysohnSpace (sp6)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)) : FrechetUrysohnSpace (sp6))) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FirstCountableTopology TopologyByExample.ConcentricCircles) (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)) : FrechetUrysohnSpace TopologyByExample.ConcentricCircles)) fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)) : SequentialSpace TopologyByExample.ConcentricCircles)) fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : SequentialSpace (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ConcentricCircles)) : (SequentialSpace (sp6)) ↔ (SequentialSpace TopologyByExample.ConcentricCircles))) fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles)) fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic138 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) : ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace (sp6))) ∧ ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles)))) fact500 fact501 fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.RadialSpace (sp6) :=
  propLogic11 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (CountablyCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)) : CountablyCompactSpace TopologyByExample.ConcentricCircles)) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (SeqCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) : SeqCompactSpace TopologyByExample.ConcentricCircles)) fact512 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : SeqCompactSpace (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) : (SeqCompactSpace (sp6)) ↔ (SeqCompactSpace TopologyByExample.ConcentricCircles))) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h1034 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp6)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.ConcentricCircles) (TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) : ¬(CompletelyNormalSpace TopologyByExample.ConcentricCircles))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)) : (TopologyByExample.ContainsBetaNat (sp6)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles))) fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)) : SigmaCompactSpace TopologyByExample.ConcentricCircles)) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (LindelofSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)) : LindelofSpace TopologyByExample.ConcentricCircles)) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (LindelofSpace TopologyByExample.ConcentricCircles) (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)) : HereditarilyLindelofSpace TopologyByExample.ConcentricCircles)) fact525 fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)) : (PerfectlyNormalSpace (sp6)) ↔ (PerfectlyNormalSpace TopologyByExample.ConcentricCircles))) fact527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : T2Space (sp6) :=
  propLogic11 (T2Space TopologyByExample.ConcentricCircles) (T2Space (sp6)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ConcentricCircles)) : T2Space (sp6))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic1 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) : ((CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.ConcentricCircles)))) fact527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic21 (CompletelyNormalSpace (sp6)) (TopologyByExample.HereditarilyParacompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6)) : CompletelyNormalSpace (sp6))) fact529 fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)) : (TopologyByExample.HereditarilySeparableSpace (sp6)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles))) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h1061 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic40 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ConcentricCircles)) : ((TopologyByExample.ScatteredSpace (sp6)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1064 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic40 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) : ((ZeroDimensionalSpace (sp6)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h1068 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic40 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ConcentricCircles)) : ((TopologyByExample.FSpace (sp6)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic0 (ExtremallyDisconnected (sp6)) (TopologyByExample.FSpace (sp6)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp6)) : TopologyByExample.FSpace (sp6))) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogic79 (CompactSpace TopologyByExample.ConcentricCircles) (Countable TopologyByExample.ConcentricCircles) (∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)) : ∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) fact500 fact501 fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(Finite TopologyByExample.ConcentricCircles) :=
  propLogic2 (Countable TopologyByExample.ConcentricCircles) (Finite TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConcentricCircles)) : Countable TopologyByExample.ConcentricCircles)) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)) : ((∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (Finite TopologyByExample.ConcentricCircles)))) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic2 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp6)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp6)) : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles))) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles)) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ConcentricCircles)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles))) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ConcentricCircles)) : ((TopologyByExample.PathPreconnectedSpace (sp6)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : PreconnectedSpace (sp6) :=
  propLogic17 (PreconnectedSpace (sp6)) (TopologyByExample.PathPreconnectedSpace (sp6)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp6)) : PreconnectedSpace (sp6))) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : CompactSpace (sp6) :=
  have _h1090 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (CompactSpace (sp6)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ConcentricCircles)) : CompactSpace (sp6))) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(SecondCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) (SecondCountableTopology TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(SecondCountableTopology (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinCompact.Space)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.FranklinCompact.Space)))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(Finite (sp4)) :=
  propLogic0 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic16 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space)) fact233 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space)) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : CompletelyRegularSpace (sp4) :=
  propLogic164 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyRegularSpace TopologyByExample.FranklinCompact.Space) → (CompletelyRegularSpace (sp4))) ∧ ((CompletelyRegularSpace (sp4)) → (CompletelyRegularSpace TopologyByExample.FranklinCompact.Space)))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1106 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic40 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) : ((ZeroDimensionalSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(Countable (sp4)) :=
  propLogic12 (CompletelyRegularSpace (sp4)) (Countable (sp4)) (ZeroDimensionalSpace (sp4)) (fun _ _ ↦ («conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (sp4)) : ZeroDimensionalSpace (sp4))) fact556 fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologicalSpace.MetrizableSpace (sp4)) → (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.FranklinCompact.Space)) : ((FrechetUrysohnSpace (sp4)) → (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)))) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h1118 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ContainsBetaNat (sp4)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space))) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyNormalSpace (sp4)) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic21 (CompletelyNormalSpace (sp4)) (TopologyByExample.HereditarilyParacompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)) : CompletelyNormalSpace (sp4))) fact277 fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h1135 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic40 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ScatteredSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h1139 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic40 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.FSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic0 (ExtremallyDisconnected (sp4)) (TopologyByExample.FSpace (sp4)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)) : TopologyByExample.FSpace (sp4))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact234 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FranklinCompact.Space)) : ((∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (Finite TopologyByExample.FranklinCompact.Space)))) fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic12 (TopologyByExample.CountablyTightSpace (sp4)) (TopologyByExample.DyadicSpace (sp4)) (TopologicalSpace.MetrizableSpace (sp4)) (fun _ _ ↦ («conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (sp4)) : TopologicalSpace.MetrizableSpace (sp4))) fact261 fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact382
-- 0000000000000010000000100001: beta-half-line-high-weight-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := ⟨fact2, fact5, fact8, fact0, fact10, fact4, fact3, fact11, fact19, fact23, fact24, fact25, fact22, fact16, fact21, fact26, fact28, fact27, fact29, fact34, fact33, fact36, fact13, fact37, fact9, fact39, fact38, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  Core.mk_realises 138428416 (dec_false fact2) (dec_false fact5) (dec_false fact8) (dec_false fact0) (dec_false fact10) (dec_false fact4) (dec_false fact3) (dec_false fact11) (dec_false fact19) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact22) (dec_false fact16) (dec_true fact21) (dec_false fact26) (dec_false fact28) (dec_false fact27) (dec_false fact29) (dec_false fact34) (dec_false fact33) (dec_false fact36) (dec_true fact13) (dec_false fact37) (dec_false fact9) (dec_false fact39) (dec_false fact38) (dec_true fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineHighWeightRemainder.Space), inferInstance, ⟨fact6, fact7⟩, realises3⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨fact42, fact51, fact49, fact40, fact53, fact50, fact54, fact52, fact46, fact55, fact56, fact47, fact58, fact59, fact62, fact64, fact60, fact61, fact65, fact57, fact67, fact69, fact71, fact72, fact73, fact43, fact44, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false fact42) (dec_false fact51) (dec_false fact49) (dec_false fact40) (dec_false fact53) (dec_false fact50) (dec_false fact54) (dec_false fact52) (dec_true fact46) (dec_true fact55) (dec_true fact56) (dec_true fact47) (dec_true fact58) (dec_true fact59) (dec_false fact62) (dec_false fact64) (dec_true fact60) (dec_true fact61) (dec_false fact65) (dec_true fact57) (dec_true fact67) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact43) (dec_true fact44) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨fact48, fact45⟩, realises45⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact79, fact84, fact90, fact100, fact104, fact83, fact106, fact112, fact115, fact116, fact118, fact123, fact129, fact137, fact142, fact143, fact145, fact146, fact147, fact149, fact154, fact163, fact165, fact167, fact169, fact171, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact79) (dec_false fact84) (dec_true fact90) (dec_true fact100) (dec_false fact104) (dec_false fact83) (dec_false fact106) (dec_false fact112) (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_true fact123) (dec_true fact129) (dec_true fact137) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact154) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact175, fact176⟩, realises71⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact181, fact183, fact184, fact185, fact186, fact182, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact206, fact207, fact208, fact209, fact210, fact211, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact181) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_false fact182) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact218, fact202⟩, realises72⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact222, fact224, fact229, fact237, fact241, fact242, fact244, fact248, fact254, fact257, fact262, fact253, fact268, fact276, fact279, fact280, fact282, fact283, fact285, fact288, fact289, fact295, fact299, fact301, fact303, fact306, fact307, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact222) (dec_false fact224) (dec_true fact229) (dec_true fact237) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_false fact248) (dec_false fact254) (dec_true fact257) (dec_true fact262) (dec_false fact253) (dec_true fact268) (dec_true fact276) (dec_false fact279) (dec_false fact280) (dec_false fact282) (dec_false fact283) (dec_false fact285) (dec_false fact288) (dec_false fact289) (dec_false fact295) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact306) (dec_false fact307) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact312, fact278⟩, realises84⟩
-- 0011000001101100000010000000: product(alexandroff-duplicate-cantor, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact317, fact319, fact326, fact328, fact331, fact332, fact333, fact334, fact336, fact337, fact341, fact335, fact344, fact347, fact349, fact354, fact357, fact358, fact360, fact362, fact366, fact369, fact372, fact374, fact375, fact381, fact383, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  Core.mk_realises 1062412 (dec_false fact317) (dec_false fact319) (dec_true fact326) (dec_true fact328) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_true fact337) (dec_true fact341) (dec_false fact335) (dec_true fact344) (dec_true fact347) (dec_false fact349) (dec_false fact354) (dec_false fact357) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_true fact366) (dec_false fact369) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact381) (dec_false fact383) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact388, fact348⟩, realises85⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact392, fact396, fact404, fact414, fact416, fact417, fact418, fact419, fact424, fact430, fact435, fact436, fact443, fact449, fact451, fact453, fact460, fact459, fact462, fact463, fact472, fact474, fact478, fact480, fact482, fact484, fact423, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact392) (dec_false fact396) (dec_true fact404) (dec_true fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact424) (dec_true fact430) (dec_true fact435) (dec_true fact436) (dec_true fact443) (dec_true fact449) (dec_false fact451) (dec_false fact453) (dec_false fact460) (dec_false fact459) (dec_false fact462) (dec_false fact463) (dec_false fact472) (dec_false fact474) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact484) (dec_true fact423) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact489, fact450⟩, realises89⟩
-- 0011000111111100000000000111: uniform-cone(concentric-circles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) := ⟨fact494, fact496, fact499, fact503, fact506, fact495, fact507, fact509, fact510, fact513, fact515, fact516, fact519, fact520, fact523, fact528, fact531, fact530, fact533, fact534, fact535, fact537, fact536, fact541, fact542, fact544, fact546, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  Core.mk_realises 234897292 (dec_false fact494) (dec_false fact496) (dec_true fact499) (dec_true fact503) (dec_false fact506) (dec_false fact495) (dec_false fact507) (dec_true fact509) (dec_true fact510) (dec_true fact513) (dec_true fact515) (dec_true fact516) (dec_true fact519) (dec_true fact520) (dec_false fact523) (dec_false fact528) (dec_false fact531) (dec_false fact530) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact537) (dec_false fact536) (dec_false fact541) (dec_false fact542) (dec_true fact544) (dec_true fact546) (dec_true fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), inferInstance, ⟨fact549, fact529⟩, realises109⟩
-- 0011011001101100000000000001: uniform-cone(franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) := ⟨fact553, fact558, fact228, fact236, fact559, fact560, fact561, fact247, fact562, fact256, fact261, fact252, fact267, fact563, fact565, fact567, fact569, fact568, fact570, fact571, fact557, fact573, fact572, fact575, fact576, fact577, fact578, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  Core.mk_realises 134231660 (dec_false fact553) (dec_false fact558) (dec_true fact228) (dec_true fact236) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact247) (dec_false fact562) (dec_true fact256) (dec_true fact261) (dec_false fact252) (dec_true fact267) (dec_true fact563) (dec_false fact565) (dec_false fact567) (dec_false fact569) (dec_false fact568) (dec_false fact570) (dec_false fact571) (dec_false fact557) (dec_false fact573) (dec_false fact572) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact311, fact277⟩, realises124⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
