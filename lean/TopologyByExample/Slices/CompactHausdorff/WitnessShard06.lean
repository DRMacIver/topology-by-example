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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.ConvexLocalArcs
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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 (SecondCountableTopology TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology (sp3)) :=
  have _h5 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.ConeLexicographicSquare)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp3)) :=
  propLogic1 (Finite (sp3)) (SecondCountableTopology (sp3)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp3)) : SecondCountableTopology (sp3))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(Countable (sp3)) :=
  have _h9 : Nonempty (ℕ → Bool) := inferInstance
  have _h10 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (Countable (sp3)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.ConeLexicographicSquare))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic79 (Cardinal.mk (sp3) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp3) ≤ Cardinal.continuum)) fact7 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : Finite Bool :=
  have h23 : Finite Bool := inferInstance
  let : Finite Bool := h23
  (by
    let X := Bool
    let h_finite := h23
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic7 (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare)) fact15 fact16 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic79 (TopologyByExample.WeightAtMostContinuum (sp3)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.WeightAtMostContinuum (sp3))) fact14 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h35 : Nonempty (ℕ → Bool) := inferInstance
  have _h36 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h39 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((TopologicalSpace.SeparableSpace (sp3)) → (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h42 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : FirstCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : FirstCountableTopology (sp3) :=
  propLogic79 (FirstCountableTopology (sp3)) (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) (FirstCountableTopology (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : FirstCountableTopology (sp3))) fact27 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : FrechetUrysohnSpace (sp3) :=
  propLogic4 (FirstCountableTopology (sp3)) (FrechetUrysohnSpace (sp3)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)) : FrechetUrysohnSpace (sp3))) fact29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : CompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : T2Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare)) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)) : SequentialSpace TopologyByExample.ConeLexicographicSquare)) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : SequentialSpace (sp3) :=
  propLogic145 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) → (SequentialSpace (sp3))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.ConeLexicographicSquare) → (SequentialSpace (sp3))))) fact32 fact36 fact27 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : SecondCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare)) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic146 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp3))) ∧ ((CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp3))))) fact32 fact36 fact42 fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : TopologyByExample.RadialSpace (sp3) :=
  propLogic4 (FrechetUrysohnSpace (sp3)) (TopologyByExample.RadialSpace (sp3)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)) : TopologyByExample.RadialSpace (sp3))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : SeqCompactSpace Bool :=
  propLogic35 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact31 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : SeqCompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.ConeLexicographicSquare) (CountablyCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare)) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 (CountablyCompactSpace TopologyByExample.ConeLexicographicSquare) (SequentialSpace TopologyByExample.ConeLexicographicSquare) (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : SeqCompactSpace TopologyByExample.ConeLexicographicSquare)) fact38 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : SeqCompactSpace (sp3) :=
  propLogic79 (SeqCompactSpace (sp3)) (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : SeqCompactSpace (sp3))) fact48 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact48 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h98 : Nonempty (ℕ → Bool) := inferInstance
  have _h99 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare)))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : T2Space (sp3) :=
  propLogic79 (T2Space (sp3)) (T2Space TopologyByExample.ConeLexicographicSquare) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : T2Space (sp3))) fact36 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp3)) (SeqCompactSpace (sp3)) (T2Space (sp3)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)) : ¬(SeqCompactSpace (sp3)))) fact55 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h106 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((PerfectlyNormalSpace (sp3)) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) fact16 fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h111 : Nonempty (ℕ → Bool) := inferInstance
  have _h112 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(CompletelyNormalSpace (sp3)) :=
  have _h115 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((CompletelyNormalSpace (sp3)) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h120 : Nonempty (ℕ → Bool) := inferInstance
  have _h121 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(Subsingleton Bool) :=
  have h126 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h126
  (by
    let X := Bool
    let h_nontrivial := h126
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h128 : Nonempty (ℕ → Bool) := inferInstance
  have _h129 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)) fact66 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h134 : Nonempty (ℕ → Bool) := inferInstance
  have _h135 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic20 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact48 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic21 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact36 fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h142 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((ExtremallyDisconnected (sp3)) → (ExtremallyDisconnected (ℕ → Bool))))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic22 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact75 fact36 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h153 : Nonempty (ℕ → Bool) := inferInstance
  have _h154 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h158 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h157 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) h158 fact19
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h159 : Nonempty (ℕ → Bool) := inferInstance
  have _h160 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic149 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ConeLexicographicSquare) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)))) fact15 fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)) : ∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h165 : Nonempty (ℕ → Bool) := inferInstance
  have _h166 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h171 : Nonempty (ℕ → Bool) := inferInstance
  have _h172 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare))) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h175 : Nonempty (ℕ → Bool) := inferInstance
  have _h176 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(PreconnectedSpace Bool) :=
  propLogic93 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact33 fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(PreconnectedSpace (sp3)) :=
  have _h183 : Nonempty (ℕ → Bool) := inferInstance
  have _h184 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : (PreconnectedSpace (sp3)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : CompactSpace (sp3) :=
  propLogic79 (CompactSpace (sp3)) (CompactSpace TopologyByExample.ConeLexicographicSquare) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) : CompactSpace (sp3))) fact32 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (Finite TopologyByExample.StoneCechUncountable.Space) (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : SecondCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(Finite (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (Finite (sp2)) ↔ (Finite TopologyByExample.StoneCechUncountable.Space) ∧ (Finite (Circle × Circle)))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(Countable (sp2)) :=
  propLogic1 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact98 fact99 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) fact98 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)) : Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) fact98 fact99 fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(FirstCountableTopology (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) ∧ (FirstCountableTopology (Circle × Circle)))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic34 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact109 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)) fact110 fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) ∧ (FrechetUrysohnSpace (Circle × Circle)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic151 (Finite TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) fact92 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (SequentialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact114 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(SequentialSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.StoneCechUncountable.Space) ∧ (SequentialSpace (Circle × Circle)))) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic30 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (Finite TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)) fact119 fact98 fact99 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic29 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact98 fact99 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(SeqCompactSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) ∧ (SeqCompactSpace (Circle × Circle)))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologyByExample.DyadicSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact126 fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic52 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact128 fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h256 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h257 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic159 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence Circle)))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic82 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact114 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) fact99 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic97 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact98 fact99 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : T2Space Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic58 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact126 fact144 fact127 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h288 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h289 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic124 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : PreconnectedSpace Circle :=
  propLogic3 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(PreirreducibleSpace Circle) :=
  propLogic21 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact144 fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(ExtremallyDisconnected Circle) :=
  propLogic24 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact151 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h304 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic139 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)) : ((ExtremallyDisconnected (Circle × Circle)) → (ExtremallyDisconnected Circle)))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : RegularSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : CompletelyRegularSpace Circle :=
  propLogic9 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact157 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic22 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact159 fact144 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h317 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h318 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic160 _ _ ((«conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)) : ((TopologyByExample.FSpace (Circle × Circle)) → (TopologyByExample.FSpace Circle)) ∧ ((TopologyByExample.FSpace (Circle × Circle)) → (TopologyByExample.FSpace Circle)))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : CompactSpace (Circle × Circle) :=
  propLogic123 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact126 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h325 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h324 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic24 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) h325 fact114 fact116
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.StoneCechUncountable.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.StoneCechUncountable.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.StoneCechUncountable.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact98 fact163 fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) : FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(PreconnectedSpace (sp2)) :=
  have _h338 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  have h340 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h340
  have h341 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h341
  have _h339 : Nonempty (Circle × Circle) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : CompactSpace (sp2) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.StoneCechUncountable.Space) ∧ (CompactSpace (Circle × Circle)))) fact98 fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : T2Space (Circle × Circle) :=
  propLogic123 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact144 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : T2Space (sp2) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.StoneCechUncountable.Space) ∧ (T2Space (Circle × Circle)))) fact99 fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)) : ((SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (SecondCountableTopology TopologyByExample.OmegaOne)))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (Finite (OnePoint TopologyByExample.OmegaOne)) (SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (OnePoint TopologyByExample.OmegaOne)) : SecondCountableTopology (OnePoint TopologyByExample.OmegaOne))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(Finite (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (Finite (sp0)) ↔ (Finite (OnePoint TopologyByExample.OmegaOne)) ∧ (Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact186 fact187 fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h375 : Nonempty (ℕ → Bool) := inferInstance
  have _h376 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h381 : Nonempty (ℕ → Bool) := inferInstance
  have _h382 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h399 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h398 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h399 fact200
    exact h398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact204 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact202 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(FirstCountableTopology (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (FrechetUrysohnSpace (sp0)) ↔ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(SequentialSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (SequentialSpace (sp0)) ↔ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h415 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h414 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic51 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h415 fact213 fact207
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h419 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h418 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic4 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h419 fact213
    exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic34 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact31 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic79 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact219 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4 (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TopologyByExample.RadialSpace (sp0) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact216 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact186 fact187 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic79 (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact48 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : SeqCompactSpace (sp0) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact225 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h445 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h444 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic11 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) h445 fact200 fact204
    exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic0 (CompactSpace TopologyByExample.OmegaOne) (Finite TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic12 (Finite TopologyByExample.OmegaOne) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (SeqCompactSpace TopologyByExample.OmegaOne) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne)) fact230 fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∨ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic79 (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact36 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic56 (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : ¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact237 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) ∨ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))))) fact236 fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact204 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact186 fact187 fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact244 fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : T1Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((T1Space TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology (ℕ → Bool))))) fact246 fact248 fact27 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h491 : Nonempty (ℕ → Bool) := inferInstance
  have _h492 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic35 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact257 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic19 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact201 fact258 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact260 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact264 fact187 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic79 (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact262 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ZeroDimensionalSpace (sp0) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact261 fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic20 (Finite TopologyByExample.OmegaOne) (SeqCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)) : Finite TopologyByExample.OmegaOne)) fact230 fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne)) fact201 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) → (ExtremallyDisconnected TopologyByExample.OmegaOne)))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) ∧ (ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T1Space TopologyByExample.OmegaOne) → (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne))))) fact201 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact201 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic22 (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)))) fact272 fact273 fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic79 (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact32 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h540 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h533 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h540 fact280 fact245
  exact h533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  have _h542 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic149 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact186 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)))) fact276 fact277 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)) : ∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(PreconnectedSpace (sp0)) :=
  have _h558 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  have h560 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h560
  have h561 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h561
  have _h559 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : CompactSpace (sp0) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (CompactSpace (sp0)) ↔ (CompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact276 fact277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : T2Space (sp0) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) : (T2Space (sp0)) ↔ (T2Space (OnePoint TopologyByExample.OmegaOne)) ∧ (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) fact273 fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(Finite (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (Finite (sp4)) ↔ (Finite TopologyByExample.DoubleArrow) ∧ (Finite unitInterval))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : T1Space unitInterval :=
  propLogic3 (T1Space unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (unitInterval)) : T1Space unitInterval)) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : T1Space (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (T1Space (sp4)) ↔ (T1Space TopologyByExample.DoubleArrow) ∧ (T1Space unitInterval))) fact298 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace unitInterval) (LocallyPathConnectedSpace unitInterval) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)) : LocallyPathConnectedSpace unitInterval)) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(DiscreteTopology unitInterval) :=
  propLogic24 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact305 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic20 (DiscreteTopology unitInterval) (LocallyPathConnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact304 fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.TotallyPathDisconnectedSpace (sp4)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.TotallyPathDisconnectedSpace unitInterval))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(Countable (sp4)) :=
  propLogic71 (Countable (sp4)) (T1Space (sp4)) (TopologyByExample.TotallyPathDisconnectedSpace (sp4)) (fun _ _ ↦ («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp4)) : TopologyByExample.TotallyPathDisconnectedSpace (sp4))) fact302 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : FirstCountableTopology unitInterval :=
  propLogic3 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk unitInterval ≤ Cardinal.continuum) (CompactSpace unitInterval) (FirstCountableTopology unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)) : Cardinal.mk unitInterval ≤ Cardinal.continuum)) fact305 fact300 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic6 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum))) fact312 fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h602 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h601 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h602 fact316
    exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic7 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact317 fact297 fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : SecondCountableTopology unitInterval :=
  propLogic34 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) fact319 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologyByExample.WeightAtMostContinuum unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)) : TopologyByExample.WeightAtMostContinuum unitInterval)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval))) fact318 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact324 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.SeparableSpace unitInterval))) fact324 fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic34 (CompactSpace unitInterval) (TopologyByExample.DyadicSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)) : TopologyByExample.DyadicSpace unitInterval)) fact305 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace unitInterval) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (unitInterval)) : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact329 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : FirstCountableTopology (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FirstCountableTopology unitInterval))) fact333 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : FrechetUrysohnSpace unitInterval :=
  propLogic4 (FirstCountableTopology unitInterval) (FrechetUrysohnSpace unitInterval) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)) : FrechetUrysohnSpace unitInterval)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : FrechetUrysohnSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace unitInterval))) fact335 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : SequentialSpace unitInterval :=
  propLogic4 (FrechetUrysohnSpace unitInterval) (SequentialSpace unitInterval) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)) : SequentialSpace unitInterval)) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : SequentialSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace unitInterval))) fact338 fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h647 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h646 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h647 fact316
    exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h648 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h645 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic9 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h648 fact341 fact324
    exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace unitInterval) (SecondCountableTopology unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)) : TopologyByExample.HereditarilySeparableSpace unitInterval)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic3 (TopologyByExample.CountablyTightSpace unitInterval) (TopologyByExample.HereditarilySeparableSpace unitInterval) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)) : TopologyByExample.CountablyTightSpace unitInterval)) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace unitInterval))) fact343 fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h659 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h658 : TopologyByExample.RadialSpace unitInterval := propLogic4 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h659 fact348
    exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TopologyByExample.RadialSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace unitInterval))) fact347 fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h665 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h662 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic11 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h665 fact341 fact351
    exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h667 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h666 : SeqCompactSpace unitInterval := propLogic11 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h667 fact348 fact319
    exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : SeqCompactSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace unitInterval))) fact352 fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic16 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact338 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow)) fact298 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence unitInterval) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∨ (TopologyByExample.HasNontrivialConvergentSequence unitInterval)))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic14 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h682 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h681 : CompletelyNormalSpace unitInterval := propLogic3 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h682 fact348
    exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic14 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat unitInterval) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) ∨ (TopologyByExample.ContainsBetaNat unitInterval)))) fact359 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h688 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h687 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h688 fact317 fact341 fact333
    exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic34 (CompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)) : NormalSpace TopologyByExample.DoubleArrow)) fact317 fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic127 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (PerfectlyNormalSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 _ _ ↦ («conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : PerfectlyNormalSpace TopologyByExample.DoubleArrow)) fact363 fact329 fact364 fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : PerfectlyNormalSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (PerfectlyNormalSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)) : PerfectlyNormalSpace unitInterval)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : PerfectlyNormalSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (PerfectlyNormalSpace unitInterval))) fact365 fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)) : TopologyByExample.HereditarilyParacompactSpace unitInterval)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval))) fact363 fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h701 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h700 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic3 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h701 fact341
    exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : CompletelyNormalSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace unitInterval))) fact370 fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : TopologyByExample.HereditarilySeparableSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval))) fact342 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic16 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)) : Countable TopologyByExample.DoubleArrow)) fact373 fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.ScatteredSpace unitInterval))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : PreconnectedSpace unitInterval :=
  propLogic3 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(Subsingleton unitInterval) :=
  propLogic0 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic21 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact300 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(IndiscreteTopology unitInterval) :=
  propLogic0 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic8 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact379 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (ZeroDimensionalSpace unitInterval))) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic42 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) fact317 fact297 fact294 fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.FSpace TopologyByExample.DoubleArrow)) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected TopologyByExample.DoubleArrow) ∧ (ExtremallyDisconnected unitInterval))) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.FSpace unitInterval))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h732 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h731 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic98 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h732 fact317 fact305 fact341 fact348
    exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic71 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact333 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DyadicSpace unitInterval))) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact329 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.EberleinCompactSpace unitInterval))) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact324 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CorsonCompactSpace unitInterval))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic33 (DiscreteTopology TopologyByExample.DoubleArrow) (LocallyConnectedSpace TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact396 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (LocallyConnectedSpace (sp4)) ↔ (LocallyConnectedSpace TopologyByExample.DoubleArrow) ∧ (LocallyConnectedSpace unitInterval))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(PreconnectedSpace (sp4)) := by
  have h752 : (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (PreconnectedSpace (sp4)) → (LocallyConnectedSpace (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : PreconnectedSpace (sp4) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp4))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp4))
  have h745 : ¬(PreconnectedSpace (sp4)) := propLogic93 (PreconnectedSpace (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (LocallyConnectedSpace (sp4)) h752 fact389 fact398
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : CompactSpace (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace unitInterval))) fact317 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : T2Space (sp4) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)) : (T2Space (sp4)) ↔ (T2Space TopologyByExample.DoubleArrow) ∧ (T2Space unitInterval))) fact297 fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(SecondCountableTopology (sp1)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(Finite (sp1)) :=
  propLogic1 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(Countable (sp1)) :=
  propLogic1 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic4 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic30 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact409 fact410 fact411 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic21 (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact416 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact410 fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic34 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact408 fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic24 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact410 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact423 fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(FirstCountableTopology (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((FrechetUrysohnSpace (sp1)) → (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic33 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact423 fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(SequentialSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic140 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.CountablyTightSpace (sp1))) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact410 fact411 fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic77 (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact423 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(SeqCompactSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h812 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp1)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologyByExample.ContainsBetaNat (sp1)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : T2Space (sp1) :=
  propLogic4 (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space (sp1)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : T2Space (sp1))) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic33 (CompletelyNormalSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)) : CompletelyNormalSpace (sp1))) fact441 fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h833 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologyByExample.ScatteredSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h836 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((ZeroDimensionalSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h840 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologyByExample.FSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic1 (ExtremallyDisconnected (sp1)) (TopologyByExample.FSpace (sp1)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp1)) : TopologyByExample.FSpace (sp1))) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic21 (TopologyByExample.DyadicSpace (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (TopologyByExample.WeightAtMostContinuum (sp1)) (fun _ _ ↦ («conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact417 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact421 fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp1)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : PreconnectedSpace (sp1) :=
  propLogic3 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp1)) : PreconnectedSpace (sp1))) fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : CompactSpace (sp1) :=
  have _h860 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic4 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (CompactSpace (sp1)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : CompactSpace (sp1))) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact459 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(Countable TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic1 (Countable TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic30 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space)) fact465 fact466 fact459 fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact466 fact459 fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineRemainder.Space)) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic34 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic76 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space))) fact465 fact474 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic12 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact472 fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact476 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact467 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact479 fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466 fact459 fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact485 fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact459 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact492 fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic41 (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact491 fact459 fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact492 fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h929 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h928 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) h929 fact488
  exact h928
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact469 fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact499
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨fact3, fact5, fact10, fact18, fact22, fact23, fact25, fact29, fact30, fact39, fact44, fact45, fact51, fact54, fact56, fact57, fact59, fact60, fact62, fact65, fact69, fact72, fact77, fact79, fact81, fact84, fact85, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact3) (dec_false fact5) (dec_true fact10) (dec_true fact18) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_true fact29) (dec_true fact30) (dec_true fact39) (dec_true fact44) (dec_true fact45) (dec_true fact51) (dec_true fact54) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact65) (dec_false fact69) (dec_false fact72) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact84) (dec_false fact85) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨fact89, fact55⟩, realises12⟩
-- 0000000000000110000000000000: sum(stone-cech-uncountable, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(Finite ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) := ⟨fact93, fact97, fact101, fact102, fact105, fact96, fact106, fact108, fact113, fact118, fact122, fact124, fact125, fact132, fact133, fact135, fact138, fact139, fact141, fact143, fact148, fact156, fact162, fact165, fact166, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) = (fun i ↦ (24576 : Nat).testBit i.val) :=
  Core.mk_realises 24576 (dec_false fact93) (dec_false fact97) (dec_false fact101) (dec_false fact102) (dec_false fact105) (dec_false fact96) (dec_false fact106) (dec_false fact108) (dec_false fact113) (dec_false fact118) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_true fact132) (dec_true fact133) (dec_false fact135) (dec_false fact138) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact148) (dec_false fact156) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact172, fact174⟩, realises16⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact180, fact183, fact191, fact193, fact197, fact182, fact199, fact208, fact211, fact212, fact215, fact223, fact229, fact234, fact239, fact240, fact243, fact251, fact254, fact256, fact267, fact271, fact275, fact283, fact285, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact180) (dec_false fact183) (dec_false fact191) (dec_false fact193) (dec_false fact197) (dec_false fact182) (dec_false fact199) (dec_false fact208) (dec_false fact211) (dec_false fact212) (dec_false fact215) (dec_true fact223) (dec_true fact229) (dec_true fact234) (dec_false fact239) (dec_false fact240) (dec_false fact243) (dec_false fact251) (dec_false fact254) (dec_false fact256) (dec_true fact267) (dec_false fact271) (dec_false fact275) (dec_false fact283) (dec_false fact285) (dec_false fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact291, fact292⟩, realises34⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact295, fact310, fact315, fact323, fact326, fact328, fact332, fact334, fact337, fact340, fact346, fact350, fact354, fact358, fact362, fact367, fact369, fact371, fact372, fact376, fact384, fact387, fact388, fact389, fact391, fact393, fact395, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact295) (dec_false fact310) (dec_true fact315) (dec_true fact323) (dec_false fact326) (dec_true fact328) (dec_true fact332) (dec_true fact334) (dec_true fact337) (dec_true fact340) (dec_true fact346) (dec_true fact350) (dec_true fact354) (dec_true fact358) (dec_false fact362) (dec_true fact367) (dec_true fact369) (dec_true fact371) (dec_true fact372) (dec_false fact376) (dec_false fact384) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact400, fact401⟩, realises78⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact405, fact407, fact415, fact417, fact420, fact406, fact422, fact427, fact428, fact430, fact432, fact433, fact435, fact436, fact437, fact440, fact443, fact442, fact445, fact446, fact447, fact449, fact448, fact450, fact451, fact453, fact455, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact405) (dec_false fact407) (dec_false fact415) (dec_true fact417) (dec_false fact420) (dec_false fact406) (dec_true fact422) (dec_false fact427) (dec_false fact428) (dec_false fact430) (dec_false fact432) (dec_false fact433) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact440) (dec_false fact443) (dec_false fact442) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact449) (dec_false fact448) (dec_false fact450) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_true fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact458, fact441⟩, realises136⟩
-- 0001000000000010000000100001: beta-half-line-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(Finite TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) := ⟨fact462, fact464, fact468, fact469, fact470, fact463, fact460, fact471, fact478, fact481, fact482, fact483, fact480, fact475, fact467, fact487, fact489, fact488, fact490, fact496, fact495, fact497, fact465, fact498, fact461, fact500, fact499, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.BetaHalfLineRemainder.Space) = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  Core.mk_realises 138428424 (dec_false fact462) (dec_false fact464) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact463) (dec_false fact460) (dec_false fact471) (dec_false fact478) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact480) (dec_false fact475) (dec_true fact467) (dec_false fact487) (dec_false fact489) (dec_false fact488) (dec_false fact490) (dec_false fact496) (dec_false fact495) (dec_false fact497) (dec_true fact465) (dec_false fact498) (dec_false fact461) (dec_false fact500) (dec_false fact499) (dec_true fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineRemainder.Space), inferInstance, ⟨fact466, fact459⟩, realises146⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
