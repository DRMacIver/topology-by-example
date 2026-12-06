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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (Circle) × (OnePoint TopologyByExample.LongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology (sp1)) :=
  have _h5 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp1)) :=
  propLogic0 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact2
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
private theorem fact7 : ¬(Countable (sp1)) :=
  have _h13 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h14 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (Countable (sp1)) ↔ (Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact6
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
private theorem fact11 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h19 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h20 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  have _h23 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h24 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact0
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
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h31 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h32 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h35 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h38 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) fact8 fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(FirstCountableTopology (sp1)) :=
  have _h43 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact18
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
private theorem fact25 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h55 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h56 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic0 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact25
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
private theorem fact29 : ¬(SequentialSpace (sp1)) :=
  have _h64 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h65 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h70 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h71 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h75 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h76 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic14 _ _ _ ((«conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp1))))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : T2Space (sp1) :=
  propLogic15 (T2Space (sp1)) (T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : T2Space (sp1))) fact9 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(SeqCompactSpace (sp1)) :=
  propLogic8 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact32 fact34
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
private theorem fact40 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  have _h88 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h89 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic19 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact38 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact27 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h94 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact41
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
private theorem fact45 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h101 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h102 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h105 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h110 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h111 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact47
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
private theorem fact54 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h122 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h123 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h126 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h127 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact52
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
private theorem fact58 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h134 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h137 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h138 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic23 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) fact59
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
private theorem fact62 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h143 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h144 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ((CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)))) fact8 fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h147 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h148 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact13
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
private theorem fact70 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h163 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h164 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h167 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h168 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : PreconnectedSpace (sp1) :=
  propLogic15 (PreconnectedSpace (sp1)) (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : PreconnectedSpace (sp1))) fact50 fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : CompactSpace (sp1) :=
  propLogic15 (CompactSpace (sp1)) (CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompactSpace (sp1))) fact8 fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic0 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.LongRay)) → (SecondCountableTopology TopologyByExample.LongRay)))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(SecondCountableTopology (sp6)) :=
  have _h182 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology (OnePoint TopologyByExample.LongRay))))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(Countable Circle) :=
  propLogic12 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact82 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(Countable (sp6)) :=
  have _h190 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h191 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (Countable (sp6)) ↔ (Countable Circle) ∧ (Countable (OnePoint TopologyByExample.LongRay)))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact87 fact89 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) : (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact91 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact96 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)) : ((CompactSpace (OnePoint TopologyByExample.LongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h219 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h218 : T2Space TopologyByExample.LongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h219 fact101
    exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)) : ((T2Space (OnePoint TopologyByExample.LongRay)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (OnePoint TopologyByExample.LongRay))))) fact102 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
  propLogic31 (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.LongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay))) fact100 fact104 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact99 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) → (PerfectlyNormalSpace TopologyByExample.LongRay)))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h228 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h229 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-metrizable» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LongRay))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h234 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologicalSpace.SeparableSpace (sp6)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h239 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : T1Space TopologyByExample.LongRay :=
  propLogic17 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)) : T1Space TopologyByExample.LongRay)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic17 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)) : CountablyCompactSpace TopologyByExample.LongRay)) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic34 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (LindelofSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact117 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)) : ((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (LindelofSpace TopologyByExample.LongRay)))) fact115 fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(FirstCountableTopology (sp6)) :=
  have _h250 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay))))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : T1Space Circle :=
  propLogic17 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := by
  have h257 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
  have h256 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := propLogic36 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) h257 fact123 fact120
  exact h256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact87 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic37 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact125 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic38 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((T1Space (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.CountablyTightSpace Circle)) ∧ ((T1Space Circle) → (TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))))) fact122 fact124 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic0 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(SequentialSpace (sp6)) :=
  have _h265 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h266 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((SequentialSpace (sp6)) → (SequentialSpace Circle)) ∧ ((SequentialSpace (sp6)) → (SequentialSpace (OnePoint TopologyByExample.LongRay))))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h269 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h270 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace Circle)) ∧ ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : SeqCompactSpace Circle :=
  propLogic39 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact133 fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)) : ((FirstCountableTopology TopologyByExample.LongRay) → (SeqCompactSpace (OnePoint TopologyByExample.LongRay))))) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : SeqCompactSpace (sp6) :=
  propLogic15 (SeqCompactSpace (sp6)) (SeqCompactSpace Circle) (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : SeqCompactSpace (sp6))) fact134 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h283 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h284 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic41 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay))))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : T2Space (sp6) :=
  propLogic15 (T2Space (sp6)) (T2Space Circle) (T2Space (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : T2Space (sp6))) fact89 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact139 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h291 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic34 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact117 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) → (ParacompactSpace TopologyByExample.LongRay)))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h298 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h299 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace Circle)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact87 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic43 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((T1Space (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace Circle) ∨ (DiscreteTopology (OnePoint TopologyByExample.LongRay))) ∧ ((T1Space Circle) → (FirstCountableTopology Circle) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) ∨ (DiscreteTopology Circle)))) fact108 fact122 fact90 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay))) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h310 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h311 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace Circle)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))))) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic44 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact150 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h316 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h317 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic45 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact87 fact89 fact88 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h322 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h323 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(PreirreducibleSpace Circle) :=
  propLogic46 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact89 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact157 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h334 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected Circle)))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact161 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic47 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact163 fact89 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h345 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h346 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace Circle)) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h349 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h350 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : ((CompactSpace Circle) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder)))) fact87 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.LongRay)) : ∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h355 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h356 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-dyadic» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (SequentialSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.LongRay)) : SequentialSpace (OnePoint TopologyByExample.LongRay))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.LongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.LongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h365 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h366 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)))) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h369 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h370 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-corson-compact» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)) : PreconnectedSpace TopologyByExample.LongRay)) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)) : ((PreconnectedSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.LongRay))))) fact118 fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : PreconnectedSpace (sp6) :=
  propLogic15 (PreconnectedSpace (sp6)) (PreconnectedSpace Circle) (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : PreconnectedSpace (sp6))) fact157 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : CompactSpace (sp6) :=
  propLogic15 (CompactSpace (sp6)) (CompactSpace Circle) (CompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (OnePoint TopologyByExample.LongRay)) : CompactSpace (sp6))) fact87 fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic2 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic2 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic49 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact179 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : RegularSpace (Ultrafilter ℕ) :=
  propLogic15 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact185 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic39 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact184 fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic6 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (CompactSpace (Ultrafilter ℕ)) (FirstCountableTopology (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) fact186 fact185 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic9 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact186 fact185 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic0 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic12 (CountablyCompactSpace (Ultrafilter ℕ)) (SequentialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact198 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic11 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic7 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact201 fact186 fact185 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic13 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic16 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact200 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic21 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact185 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic2 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic50 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact200 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic17 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic51 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact185 fact210 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h429 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h428 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) h429 fact190
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic52 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact181 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic12 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact193 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact184 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic0 (DiscreteTopology (Ultrafilter ℕ)) (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)) : TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic46 (PreconnectedSpace (Ultrafilter ℕ)) (DiscreteTopology (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)) : DiscreteTopology (Ultrafilter ℕ))) fact210 fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (Countable TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum)) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Countable TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)) : Countable TopologyByExample.StoneCechRemainder)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic49 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum)) fact218 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) : PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) : ∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechRemainder) (FirstCountableTopology TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) fact229 fact230 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact229 fact230 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.StoneCechRemainder)) : TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechRemainder) (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)) : CountablyCompactSpace TopologyByExample.StoneCechRemainder)) fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (SequentialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact235 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder)) fact237 fact229 fact230 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder))) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) fact230 fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h473 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h472 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) h473 fact224
  exact h472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)) : ∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) fact223 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic0 (IndiscreteTopology TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) : SeqCompactSpace TopologyByExample.StoneCechRemainder)) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic46 (PreconnectedSpace TopologyByExample.StoneCechRemainder) (IndiscreteTopology TopologyByExample.StoneCechRemainder) (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)) : IndiscreteTopology TopologyByExample.StoneCechRemainder)) fact245 fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (Finite (sp3)) ↔ (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (Finite TopologyByExample.DoubleArrow))) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum)) fact262 fact263 fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic53 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact265 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic31 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space)) fact262 fact263 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h513 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h512 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h513 fact270
    exact h512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic31 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact271 fact273 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow))) fact269 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact262 fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow))) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : FirstCountableTopology (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow))) fact264 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : FrechetUrysohnSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow))) fact282 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : SequentialSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.DoubleArrow))) fact285 fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h546 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h545 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h546 fact270
    exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h547 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h544 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h547 fact289 fact290
    exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow))) fact288 fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.RadialSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow))) fact294 fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic54 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact294 fact262 fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h562 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h559 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic39 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h562 fact289 fact298
    exact h559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : SeqCompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow))) fact297 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic25 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space)) fact297 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow)))) fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact303 fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic55 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)))) fact305 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact309 fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow))) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h588 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h587 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic56 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h588 fact271 fact289 fact280
    exact h587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow))) fact303 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h592 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h591 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic17 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h592 fact289
    exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : CompletelyNormalSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow))) fact304 fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow))) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic57 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) fact262 fact263 fact264 fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic51 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact273 fact323 fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ZeroDimensionalSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow))) fact322 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic34 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) fact297 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact263 fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (ExtremallyDisconnected TopologyByExample.DoubleArrow))) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space))) fact330 fact263 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.FSpace TopologyByExample.DoubleArrow))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) → (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)))) fact262 fact271 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact290 fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact336 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact290 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (T1Space TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (T0Space TopologyByExample.AlexandroffDuplicateCantor.Space) (T1Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic59 (T0Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact322 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TotallyDisconnectedSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (TotallyDisconnectedSpace (sp3)) ↔ (TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TotallyDisconnectedSpace TopologyByExample.DoubleArrow))) fact346 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(DiscreteTopology (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (DiscreteTopology (sp3)) ↔ (DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (DiscreteTopology TopologyByExample.DoubleArrow))) fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(PreconnectedSpace (sp3)) :=
  propLogic46 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TotallyDisconnectedSpace (sp3)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)) : DiscreteTopology (sp3))) fact347 fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : CompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompactSpace TopologyByExample.DoubleArrow))) fact262 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : T2Space (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (T2Space TopologyByExample.DoubleArrow))) fact263 fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(Finite (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Finite (sp2)) ↔ (Finite TopologyByExample.CompactSupercontinuumStar.Space) ∧ (Finite TopologyByExample.TodorcevicCorsonCompact.Space))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact362 fact359 fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact359 fact361 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space))) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact362 fact359 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact362 fact359 fact360 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(FirstCountableTopology (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : FrechetUrysohnSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact360 fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : SequentialSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact378 fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact381 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : TopologyByExample.RadialSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact361 fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact378 fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact379 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : SeqCompactSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact387 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact362 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic44 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact378 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact392 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space)))) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact397 fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic55 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ¬(Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)))) fact399 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact386 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact397 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact405 fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : CompletelyNormalSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact398 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact413 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact412 fact359 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic46 (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Subsingleton TopologyByExample.CompactSupercontinuumStar.Space)) fact359 fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact413 fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic63 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) fact362 fact359 fact355 fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h792 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h791 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) h792 fact381 fact369
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)))) fact362 fact388 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact358 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(PreconnectedSpace (sp2)) :=
  have _h803 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h804 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : CompactSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact362 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : T2Space (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.CompactSupercontinuumStar.Space) ∧ (T2Space TopologyByExample.TodorcevicCorsonCompact.Space))) fact359 fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h812 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h812
  have h813 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h812
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h813
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h812
    let h_infinite := h813
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(Finite (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Finite (sp4)) ↔ (Finite (OnePoint (WithDiscreteTopology ℝ))) ∧ (Finite (OnePoint TopologyByExample.RationalSequence)))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h822 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h822
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h822
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact438 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1) : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum)) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) : (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum))) fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic53 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum))) fact445 fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic31 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact450 fact451 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic15 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)) : RegularSpace TopologyByExample.RationalSequence)) fact454 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic39 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)) fact455 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic66 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence))) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)))) fact453 fact454 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)))) fact452 fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact437 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(FirstCountableTopology (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic68 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact450 fact451 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : FrechetUrysohnSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))) fact465 fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.RationalSequence)) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : SequentialSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SequentialSpace (sp4)) ↔ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))) fact468 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))) fact471 fact472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.RadialSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)))) fact474 fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : SeqCompactSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact477 fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic25 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))) fact477 fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence))))) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact451 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)) : ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space (OnePoint TopologyByExample.RationalSequence))))) fact454 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)) : ¬(SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact483 fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))))) fact482 fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact486 fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic69 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence))) fact455 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (ParacompactSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) → (ParacompactSpace TopologyByExample.RationalSequence)))) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic69 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(NormalSpace TopologyByExample.RationalSequence))) fact455 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)) : ((CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (NormalSpace TopologyByExample.RationalSequence)))) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h919 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h919
  have h920 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h919
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h920
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h919
    let h_infinite := h920
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)))) fact500 fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace TopologyByExample.RationalSequence)) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic51 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)) : ZeroDimensionalSpace TopologyByExample.RationalSequence)) fact454 fact506 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic70 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)) : ((ZeroDimensionalSpace TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence))))) fact507 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ZeroDimensionalSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)))) fact504 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic34 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) : Finite (OnePoint (WithDiscreteTopology ℝ)))) fact477 fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)))) fact451 fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence)))) fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)))) fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic47 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))))) fact513 fact451 fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence)))) fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint TopologyByExample.RationalSequence)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h950 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h949 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic71 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h950 fact450 fact464 fact439
  exact h949
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)))) fact450 fact516 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact519 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)))) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)) : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)) : (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2 (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)) : FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) fact523 fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence))) fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) fact528 fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) : T1Space (OnePoint (WithDiscreteTopology ℝ)))) fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) fact500 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : T1Space TopologyByExample.RationalSequence :=
  propLogic17 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)) : T1Space TopologyByExample.RationalSequence)) fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)) : (T1Space (OnePoint TopologyByExample.RationalSequence)) ↔ (T1Space TopologyByExample.RationalSequence))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence))) fact502 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : TotallyDisconnectedSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TotallyDisconnectedSpace (sp4)) ↔ (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)))) fact532 fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic13 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))))) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(DiscreteTopology (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (DiscreteTopology (sp4)) ↔ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) ∧ (DiscreteTopology (OnePoint TopologyByExample.RationalSequence)))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(PreconnectedSpace (sp4)) :=
  propLogic46 (PreconnectedSpace (sp4)) (DiscreteTopology (sp4)) (TotallyDisconnectedSpace (sp4)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)) : DiscreteTopology (sp4))) fact536 fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : CompactSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompactSpace (sp4)) ↔ (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact450 fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : T2Space (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T2Space (sp4)) ↔ (T2Space (OnePoint (WithDiscreteTopology ℝ))) ∧ (T2Space (OnePoint TopologyByExample.RationalSequence)))) fact451 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic17 (T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h1001 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic17 (T1Space TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)) : T1Space TopologyByExample.AlexandroffSquare)) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h1006 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (T1Space TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic2 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(SecondCountableTopology (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SecondCountableTopology TopologyByExample.AlexandroffSquare) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) : ∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum)))) fact544 fact547 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum)) fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic31 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare)) fact559 fact545 fact561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic74 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact558 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic75 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact544 fact547 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(FirstCountableTopology (sp0)) :=
  propLogic75 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.AlexandroffSquare) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic76 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact542 fact558 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : ¬(SequentialSpace (sp0)) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SequentialSpace TopologyByExample.AlexandroffSquare) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact573 fact542 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h1046 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h1043 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h1046 fact572 fact574
  exact h1043
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1050 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h1049 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h1050 fact572
    exact h1049
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare)) fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare)) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare)) fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : TopologyByExample.RadialSpace (sp0) :=
  propLogic74 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact577 fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1062 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h1059 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic39 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h1062 fact572 fact583
    exact h1059
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : SeqCompactSpace (sp0) :=
  propLogic74 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.AlexandroffSquare) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SeqCompactSpace (sp0)) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (SeqCompactSpace (sp0)) → (SeqCompactSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact584 fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic0 (Finite TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)) : SecondCountableTopology TopologyByExample.AlexandroffSquare)) fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic25 (Finite TopologyByExample.AlexandroffSquare) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare)) fact585 fact587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic78 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1073 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h1072 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h1073 fact572
    exact h1072
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic42 (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) : ¬(SeqCompactSpace TopologyByExample.AlexandroffSquare))) fact545 fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic79 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact591 fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact545 fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic75 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 (DiscreteTopology TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)) fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic2 (DiscreteTopology TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)) : DiscreteTopology TopologyByExample.AlexandroffSquare)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic80 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)) : Subsingleton TopologyByExample.AlexandroffSquare)) fact602 fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare)) fact602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic17 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)) : PreconnectedSpace TopologyByExample.AlexandroffSquare)) fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 (IndiscreteTopology TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) : PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (IndiscreteTopology TopologyByExample.AlexandroffSquare) (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)) : IndiscreteTopology TopologyByExample.AlexandroffSquare)) fact609 fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : T2Space (sp0) :=
  propLogic74 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (T2Space TopologyByExample.AlexandroffSquare) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (T2Space (sp0)) → (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (T2Space (sp0)) → (T2Space TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact542 fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (DiscreteTopology TopologyByExample.AlexandroffSquare) (TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)) : DiscreteTopology TopologyByExample.AlexandroffSquare)) fact609 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) (TotallySeparatedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)) : TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare)) fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic72 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TotallySeparatedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TotallySeparatedSpace TopologyByExample.AlexandroffSquare) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic81 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact613 fact616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic63 (CompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) (Finite TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) fact559 fact545 fact587 fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic82 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1125 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h1124 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h1125 fact599
  exact h1124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic2 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact558 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : PreconnectedSpace (sp0) :=
  propLogic83 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (PreconnectedSpace TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (sp0)) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (sp0)) → (PreconnectedSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact626 fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : CompactSpace (sp0) :=
  propLogic83 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (CompactSpace TopologyByExample.AlexandroffSquare) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompactSpace (sp0)) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompactSpace (sp0)) → (CompactSpace TopologyByExample.AlexandroffSquare)))) fact544 fact547 fact573 fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : ¬(SecondCountableTopology (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(Countable (sp5)) :=
  propLogic0 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635 fact636 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum))) fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space))) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) fact635 fact636 fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologicalSpace.MetrizableSpace (sp5)) → (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : ¬(FirstCountableTopology (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space))) fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact647 fact636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) (Finite TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635 fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) fact648 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((FrechetUrysohnSpace (sp5)) → (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic87 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635 fact636 fact644 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact653 fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(SequentialSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic87 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635 fact636 fact644 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic88 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp5)) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact635 fact636 fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.RadialSpace (sp5)) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(SeqCompactSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h1191 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic29 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp5)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic89 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ h3 h4 ↦ («conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) fact635 fact636 fact644 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologyByExample.ContainsBetaNat (sp5)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : T2Space (sp5) :=
  propLogic11 (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space (sp5)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : T2Space (sp5))) fact636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((CompletelyNormalSpace (sp5)) → (CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic21 (CompletelyNormalSpace (sp5)) (TopologyByExample.HereditarilyParacompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)) : CompletelyNormalSpace (sp5))) fact667 fact668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h1214 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.ScatteredSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1217 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((ZeroDimensionalSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h1221 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.FSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic0 (ExtremallyDisconnected (sp5)) (TopologyByExample.FSpace (sp5)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp5)) : TopologyByExample.FSpace (sp5))) fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (Finite TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space))) fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (Finite TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) fact649 fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.DyadicSpace (sp5)) → (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)))) fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact644 fact642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space))) fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp5)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : PreconnectedSpace (sp5) :=
  propLogic17 (PreconnectedSpace (sp5)) (TopologyByExample.PathPreconnectedSpace (sp5)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp5)) : PreconnectedSpace (sp5))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : CompactSpace (sp5) :=
  have _h1245 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic11 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (CompactSpace (sp5)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) : CompactSpace (sp5))) fact635
-- 0000000000000010000000000001: product(beta-half-line-high-weight-remainder, beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact3, fact7, fact11, fact12, fact15, fact16, fact17, fact19, fact26, fact29, fact31, fact25, fact35, fact40, fact32, fact42, fact45, fact46, fact48, fact54, fact55, fact58, fact60, fact62, fact63, fact70, fact71, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  Core.mk_realises 134234112 (dec_false fact3) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact26) (dec_false fact29) (dec_false fact31) (dec_false fact25) (dec_false fact35) (dec_false fact40) (dec_true fact32) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact70) (dec_false fact71) (dec_true fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact75, fact34⟩, realises41⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact81, fact86, fact95, fact106, fact110, fact112, fact114, fact121, fact128, fact130, fact131, fact127, fact137, fact138, fact140, fact141, fact144, fact146, fact149, fact152, fact155, fact160, fact165, fact166, fact168, fact172, fact173, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact81) (dec_false fact86) (dec_true fact95) (dec_true fact106) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact121) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact127) (dec_true fact137) (dec_true fact138) (dec_false fact140) (dec_false fact141) (dec_false fact144) (dec_false fact146) (dec_false fact149) (dec_false fact152) (dec_false fact155) (dec_false fact160) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact172) (dec_false fact173) (dec_true fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact178, fact139⟩, realises56⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact181, fact180, fact183, fact189, fact192, fact184, fact193, fact194, fact197, fact199, fact203, fact196, fact195, fact205, fact202, fact191, fact206, fact190, fact207, fact208, fact211, fact200, fact201, fact212, fact213, fact214, fact215, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact181) (dec_false fact180) (dec_false fact183) (dec_true fact189) (dec_false fact192) (dec_true fact184) (dec_true fact193) (dec_false fact194) (dec_false fact197) (dec_false fact199) (dec_false fact203) (dec_false fact196) (dec_false fact195) (dec_false fact205) (dec_true fact202) (dec_false fact191) (dec_false fact206) (dec_false fact190) (dec_false fact207) (dec_false fact208) (dec_true fact211) (dec_true fact200) (dec_true fact201) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact186, fact185⟩, realises74⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨fact220, fact219, fact222, fact223, fact226, fact228, fact227, fact231, fact234, fact236, fact239, fact233, fact232, fact241, fact238, fact225, fact242, fact224, fact243, fact244, fact245, fact246, fact237, fact247, fact248, fact250, fact249, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false fact220) (dec_false fact219) (dec_false fact222) (dec_true fact223) (dec_false fact226) (dec_false fact228) (dec_false fact227) (dec_false fact231) (dec_false fact234) (dec_false fact236) (dec_false fact239) (dec_false fact233) (dec_false fact232) (dec_false fact241) (dec_true fact238) (dec_false fact225) (dec_false fact242) (dec_false fact224) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_true fact237) (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_false fact249) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨fact229, fact230⟩, realises75⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact257, fact259, fact268, fact275, fact278, fact258, fact279, fact281, fact284, fact287, fact293, fact296, fact300, fact302, fact307, fact312, fact314, fact316, fact318, fact321, fact326, fact329, fact332, fact334, fact335, fact340, fact342, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false fact257) (dec_false fact259) (dec_true fact268) (dec_true fact275) (dec_false fact278) (dec_false fact258) (dec_false fact279) (dec_true fact281) (dec_true fact284) (dec_true fact287) (dec_true fact293) (dec_true fact296) (dec_true fact300) (dec_true fact302) (dec_false fact307) (dec_false fact312) (dec_true fact314) (dec_true fact316) (dec_false fact318) (dec_false fact321) (dec_true fact326) (dec_false fact329) (dec_false fact332) (dec_false fact334) (dec_false fact335) (dec_false fact340) (dec_false fact342) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact351, fact352⟩, realises77⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact356, fact366, fact367, fact368, fact371, fact365, fact373, fact374, fact377, fact380, fact383, fact385, fact391, fact396, fact402, fact404, fact406, fact409, fact411, fact417, fact418, fact422, fact424, fact426, fact428, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false fact356) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact371) (dec_false fact365) (dec_false fact373) (dec_false fact374) (dec_true fact377) (dec_true fact380) (dec_true fact383) (dec_true fact385) (dec_true fact391) (dec_true fact396) (dec_false fact402) (dec_false fact404) (dec_true fact406) (dec_true fact409) (dec_false fact411) (dec_false fact417) (dec_false fact418) (dec_false fact422) (dec_false fact424) (dec_false fact426) (dec_false fact428) (dec_false fact430) (dec_true fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact433, fact434⟩, realises111⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact436, fact443, fact449, fact459, fact460, fact442, fact462, fact463, fact467, fact470, fact473, fact476, fact479, fact481, fact485, fact488, fact493, fact496, fact498, fact503, fact509, fact512, fact515, fact518, fact521, fact527, fact530, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact436) (dec_false fact443) (dec_true fact449) (dec_true fact459) (dec_false fact460) (dec_false fact442) (dec_false fact462) (dec_false fact463) (dec_true fact467) (dec_true fact470) (dec_true fact473) (dec_true fact476) (dec_true fact479) (dec_true fact481) (dec_false fact485) (dec_false fact488) (dec_false fact493) (dec_false fact496) (dec_false fact498) (dec_true fact503) (dec_true fact509) (dec_false fact512) (dec_false fact515) (dec_false fact518) (dec_false fact521) (dec_false fact527) (dec_false fact530) (dec_false fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact540, fact541⟩, realises130⟩
-- 0001000000011100000000000001: wedge(connected-lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) := ⟨fact551, fact555, fact557, fact563, fact565, fact554, fact566, fact567, fact570, fact571, fact576, fact582, fact586, fact589, fact593, fact596, fact598, fact599, fact601, fact607, fact612, fact617, fact619, fact620, fact621, fact624, fact625, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  Core.mk_realises 134232072 (dec_false fact551) (dec_false fact555) (dec_false fact557) (dec_true fact563) (dec_false fact565) (dec_false fact554) (dec_false fact566) (dec_false fact567) (dec_false fact570) (dec_false fact571) (dec_false fact576) (dec_true fact582) (dec_true fact586) (dec_true fact589) (dec_false fact593) (dec_false fact596) (dec_false fact598) (dec_false fact599) (dec_false fact601) (dec_false fact607) (dec_false fact612) (dec_false fact617) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact624) (dec_false fact625) (dec_true fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact628, fact613⟩, realises171⟩
-- 0000001000000110000000000001: uniform-cone(measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) := ⟨fact632, fact634, fact639, fact640, fact643, fact633, fact645, fact646, fact652, fact656, fact658, fact659, fact660, fact661, fact663, fact666, fact669, fact668, fact671, fact672, fact673, fact675, fact674, fact676, fact679, fact681, fact683, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  Core.mk_realises 134242368 (dec_false fact632) (dec_false fact634) (dec_false fact639) (dec_false fact640) (dec_false fact643) (dec_false fact633) (dec_true fact645) (dec_false fact646) (dec_false fact652) (dec_false fact656) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact663) (dec_false fact666) (dec_false fact669) (dec_false fact668) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact675) (dec_false fact674) (dec_false fact676) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_true fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact686, fact667⟩, realises176⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
