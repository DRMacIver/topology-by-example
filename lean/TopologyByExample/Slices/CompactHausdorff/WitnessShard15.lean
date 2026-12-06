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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := (ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp9 := (Circle × Circle) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp5)) ↔ (Finite TopologyByExample.FortTwoToC.Space) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact9 fact6 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact6 fact8 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(Countable (sp5)) :=
  propLogic0 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact9 fact6 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact9 fact6 fact7 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(FirstCountableTopology (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(SequentialSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h52 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h51 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h52 fact27
    exact h51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic51 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact31 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic52 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact29 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h59 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h48 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic53 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h59 fact26 fact34
  exact h48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h63 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h62 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic11 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h63 fact26
    exact h62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : TopologyByExample.RadialSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact8 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic62 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact9 fact6 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : SeqCompactSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact40 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact40 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact46 fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact48 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact52 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic51 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact31 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h98 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h97 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic17 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h98 fact27
    exact h97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic73 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)) : ((CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact58 fact28 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : CompletelyNormalSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact47 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact39 fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact67 fact6 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic42 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact64 fact29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic43 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact28 fact69 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic101 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact70 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ZeroDimensionalSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact68 fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic51 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact40 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact6 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic59 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact76 fact6 fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h141 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h136 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h141 fact81 fact16
  exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))) fact9 fact79 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(PreconnectedSpace (sp5)) :=
  have _h156 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h157 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : CompactSpace (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp5)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact9 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact28 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : T2Space (sp5) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp5)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact6 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h172 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h171 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h172 fact97
    exact h171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic17 (T1Space TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : T1Space TopologyByExample.ClosedOrdinalCPlus.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h176 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h175 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h176 fact97
    exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h182 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h181 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic79 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h182 fact102 fact97 fact104
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact103 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic154 (Countable TopologyByExample.ClosedOrdinalCPlus.Space) (NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T1Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact99 fact101 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact102 fact98 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h191 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h190 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic53 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h191 fact97 fact105
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h196 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h195 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic53 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h196 fact97 fact105
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h200 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h199 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h200 fact97
    exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic62 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact102 fact98 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact117 fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact121 fact98 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic36 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact102 fact98 fact96 fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact100 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h221 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h220 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic75 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h221 fact97 fact109
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) (IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact122 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(SecondCountableTopology (sp2)) :=
  have _h229 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(Countable (sp2)) :=
  have _h235 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h236 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Countable (sp2)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable TopologyByExample.TodorcevicCorsonCompact.Space))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  have _h239 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h240 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  have _h243 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h244 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h247 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h248 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h251 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologicalSpace.SeparableSpace (sp2)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h254 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(FirstCountableTopology (sp2)) :=
  have _h257 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic15 (TopologyByExample.CorsonCompactSpace (sp2)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CorsonCompactSpace (sp2))) fact5 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : FrechetUrysohnSpace (sp2) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp2)) (FrechetUrysohnSpace (sp2)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)) : FrechetUrysohnSpace (sp2))) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : SequentialSpace (sp2) :=
  propLogic11 (FrechetUrysohnSpace (sp2)) (SequentialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp2)) : SequentialSpace (sp2))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic118 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))))) fact9 fact6 fact81 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : TopologyByExample.RadialSpace (sp2) :=
  propLogic11 (FrechetUrysohnSpace (sp2)) (TopologyByExample.RadialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)) : TopologyByExample.RadialSpace (sp2))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact145 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : SeqCompactSpace (sp2) :=
  propLogic15 (SeqCompactSpace (sp2)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace (sp2))) fact40 fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h284 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h285 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space)))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : T2Space (sp2) :=
  propLogic15 (T2Space (sp2)) (T2Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space (sp2))) fact6 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp2)) (SeqCompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)) : ¬(SeqCompactSpace (sp2)))) fact155 fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h294 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T1Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic139 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((T1Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)))) fact53 fact158 fact144 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic21 (CompletelyNormalSpace (sp2)) (TopologyByExample.HereditarilyParacompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)) : CompletelyNormalSpace (sp2))) fact155 fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h305 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h306 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h309 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h310 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic39 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ZeroDimensionalSpace (sp2) :=
  propLogic15 (ZeroDimensionalSpace (sp2)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ZeroDimensionalSpace (sp2))) fact68 fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h315 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((ExtremallyDisconnected (sp2)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h318 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h319 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h322 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h323 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)))) fact9 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h326 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h327 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h330 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h331 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic39 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact68 fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(PreconnectedSpace (sp2)) :=
  have _h338 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h339 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic3 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (PreconnectedSpace (sp2)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : CompactSpace (sp2) :=
  propLogic15 (CompactSpace (sp2)) (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace (sp2))) fact9 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic17 (T1Space TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : T1Space TopologyByExample.BetaNatIdentifiedPair.Space)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic21 (TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) (Finite TopologyByExample.BetaNatIdentifiedPair.Space) (T1Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact178 fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(Finite (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (Finite (sp1)) ↔ (Finite TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (Finite TopologyByExample.StoneCechRemainder))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) : ∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic11 (CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic30 (RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space)) fact189 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder))) fact193 fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder))) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) fact201 fact177 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(FirstCountableTopology (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (FirstCountableTopology TopologyByExample.StoneCechRemainder))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic136 (Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) fact201 fact177 fact204 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (FrechetUrysohnSpace TopologyByExample.StoneCechRemainder))) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact186 fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact207 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(SequentialSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (SequentialSpace TopologyByExample.StoneCechRemainder))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact201 fact177 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder))) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(SeqCompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (SeqCompactSpace TopologyByExample.StoneCechRemainder))) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)))) fact216 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder)))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact177 fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder))) fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (CompletelyNormalSpace TopologyByExample.StoneCechRemainder))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder))) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic79 (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact201 fact177 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ZeroDimensionalSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder))) fact190 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechRemainder))) fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h437 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h436 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) h437 fact196
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : ((CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechRemainder) → (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechRemainder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) → (CompactSpace TopologyByExample.StoneCechRemainder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)))) fact201 fact234 fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic44 (TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) (Finite TopologyByExample.BetaNatIdentifiedPair.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) fact180 fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder))) fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact204 fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder))) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) (FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) : FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(PreconnectedSpace (sp1)) :=
  have _h452 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h453 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : ((PreconnectedSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : CompactSpace (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (CompactSpace TopologyByExample.StoneCechRemainder))) fact201 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : T2Space (sp1) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (T2Space TopologyByExample.StoneCechRemainder))) fact177 fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(Finite (sp7)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (Finite (sp7)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (OnePoint TopologyByExample.LongRay)))) fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LongRay))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(Countable (sp7)) :=
  propLogic0 (Countable (sp7)) (TopologicalSpace.SeparableSpace (sp7)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp7)) : TopologicalSpace.SeparableSpace (sp7))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) : (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum))) fact256 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : Finite Bool :=
  have h484 : Finite Bool := inferInstance
  let : Finite Bool := h484
  (by
    let X := Bool
    let h_finite := h484
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)) : ((CompactSpace (OnePoint TopologyByExample.LongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h493 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h492 : T2Space TopologyByExample.LongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h493 fact266
    exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)) : ((T2Space (OnePoint TopologyByExample.LongRay)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (OnePoint TopologyByExample.LongRay))))) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
  propLogic49 (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.LongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay))) fact265 fact269 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)))) fact264 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) → (PerfectlyNormalSpace TopologyByExample.LongRay)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T1Space TopologyByExample.LongRay :=
  propLogic17 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)) : T1Space TopologyByExample.LongRay)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic17 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)) : CountablyCompactSpace TopologyByExample.LongRay)) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic51 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (LindelofSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact280 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic52 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)) : ((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (LindelofSpace TopologyByExample.LongRay)))) fact278 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(FirstCountableTopology (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (FirstCountableTopology (sp7)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.LongRay)))) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (SequentialSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.LongRay)) : SequentialSpace (OnePoint TopologyByExample.LongRay))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (FrechetUrysohnSpace (sp7)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(SequentialSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (SequentialSpace (sp7)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (OnePoint TopologyByExample.LongRay)))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := by
  have h525 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
  have h524 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := propLogic53 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) h525 fact289 fact283
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.CountablyTightSpace (sp7)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h529 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h528 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic11 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h529 fact292
    exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h531 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay))
    have h530 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay) := propLogic11 (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) h531 fact289
    exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.RadialSpace (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.RadialSpace (sp7)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)))) fact293 fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : SeqCompactSpace Bool :=
  propLogic42 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact296 fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : SeqCompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)) : ((FirstCountableTopology TopologyByExample.LongRay) → (SeqCompactSpace (OnePoint TopologyByExample.LongRay))))) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : SeqCompactSpace (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (SeqCompactSpace (sp7)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)))) fact299 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact299 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay))))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h552 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h551 : CompletelyNormalSpace (ℕ → Bool) := propLogic17 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h552 fact292
    exact h551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic34 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h557 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h556 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic17 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) h557 fact266
    exact h556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic73 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)) : ((CompletelyNormalSpace TopologyByExample.LongRay) → (T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay))))) fact307 fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay)) :=
  propLogic34 (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (sp7)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))))) fact306 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (PerfectlyNormalSpace (sp7)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic51 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact280 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) → (ParacompactSpace TopologyByExample.LongRay)))) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.HereditarilyParacompactSpace (sp7)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : CompletelyNormalSpace (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (CompletelyNormalSpace (sp7)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)))) fact305 fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp7)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)))) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Subsingleton Bool) :=
  have h580 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h580
  (by
    let X := Bool
    let h_nontrivial := h580
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic95 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)) : PreconnectedSpace TopologyByExample.LongRay)) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 (IndiscreteTopology TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)) : PerfectlyNormalSpace TopologyByExample.LongRay)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic5 (PreconnectedSpace TopologyByExample.LongRay) (IndiscreteTopology TopologyByExample.LongRay) (ZeroDimensionalSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)) : IndiscreteTopology TopologyByExample.LongRay)) fact323 fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) → (ZeroDimensionalSpace TopologyByExample.LongRay)))) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (ZeroDimensionalSpace (sp7)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : T2Space (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic51 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact299 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic35 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact331 fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (ExtremallyDisconnected (sp7)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.LongRay)))) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic59 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact337 fact331 fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.FSpace (sp7)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay)))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : CompactSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h619 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint TopologyByExample.LongRay
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder)))
    have h616 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic105 (CompactSpace (OnePoint TopologyByExample.LongRay)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h619 fact340 fact265 fact292 fact289
    exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.LongRay)) : ∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay)))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.LongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.LongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(PreconnectedSpace (sp7)) :=
  have _h633 : Nonempty (ℕ → Bool) := inferInstance
  have _h634 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : ((PreconnectedSpace (sp7)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : CompactSpace (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (CompactSpace (sp7)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (OnePoint TopologyByExample.LongRay)))) fact340 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : T2Space (sp7) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.LongRay)) : (T2Space (sp7)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (OnePoint TopologyByExample.LongRay)))) fact331 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h642 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h642
  have h643 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h642
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h643
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h642
    let h_infinite := h643
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (Finite (sp3)) ↔ (Finite (OnePoint (WithDiscreteTopology ℝ))) ∧ (Finite TopologyByExample.FranklinCompact.Space))) fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h652 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h652
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h652
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact354 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic29 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact361 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic49 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact364 fact365 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact367 fact368 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) fact366 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact353 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(FirstCountableTopology (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic119 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact364 fact365 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : SequentialSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space))) fact379 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space))) fact382 fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact383 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic62 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact367 fact368 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : SeqCompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) fact387 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic25 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))) fact387 fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact365 fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)))) fact393 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact396 fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact368 fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space))) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h729 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h729
  have h730 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h729
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h730
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h729
    let h_infinite := h730
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact406 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) : ParacompactSpace TopologyByExample.FranklinCompact.Space)) fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic87 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space)) fact409 fact368 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ZeroDimensionalSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact408 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic51 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) : Finite (OnePoint (WithDiscreteTopology ℝ)))) fact387 fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic35 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)))) fact365 fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) ∧ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)))) fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic59 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))))) fact415 fact365 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h754 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h753 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic120 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h754 fact364 fact377 fact355
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact364 fact367 fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact420 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact367 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact424 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic39 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(PreconnectedSpace (sp3)) :=
  have _h775 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h776 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : CompactSpace (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompactSpace (sp3)) ↔ (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space))) fact364 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : T2Space (sp3) :=
  propLogic29 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)) : (T2Space (sp3)) ↔ (T2Space (OnePoint (WithDiscreteTopology ℝ))) ∧ (T2Space TopologyByExample.FranklinCompact.Space))) fact365 fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(SecondCountableTopology (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(Finite (sp4)) :=
  propLogic0 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space)) fact149 fact154 fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space))) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologicalSpace.MetrizableSpace (sp4)) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(FirstCountableTopology (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : FrechetUrysohnSpace (sp4) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : SequentialSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic138 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4))) ∧ ((CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact149 fact154 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : TopologyByExample.RadialSpace (sp4) :=
  propLogic11 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : SeqCompactSpace (sp4) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h821 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ¬(Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.ContainsBetaNat (sp4)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space))) fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact150 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : T2Space (sp4) :=
  propLogic11 (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space (sp4))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic1 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic21 (CompletelyNormalSpace (sp4)) (TopologyByExample.HereditarilyParacompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)) : CompletelyNormalSpace (sp4))) fact461 fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h842 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.ScatteredSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h845 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((ZeroDimensionalSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h849 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic40 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.FSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic0 (ExtremallyDisconnected (sp4)) (TopologyByExample.FSpace (sp4)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)) : TopologyByExample.FSpace (sp4))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (Finite TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (Finite TopologyByExample.TodorcevicCorsonCompact.Space)))) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic2 (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp4)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp4)) : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space))) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : PreconnectedSpace (sp4) :=
  propLogic17 (PreconnectedSpace (sp4)) (TopologyByExample.PathPreconnectedSpace (sp4)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp4)) : PreconnectedSpace (sp4))) fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : CompactSpace (sp4) :=
  have _h865 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CompactSpace (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace (sp4))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(SecondCountableTopology (sp8)) :=
  have _h871 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((SecondCountableTopology (sp8)) → (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ¬(Finite (sp8)) :=
  propLogic0 (Finite (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(Countable (sp8)) :=
  have _h875 : Nonempty (ℕ → Bool) := inferInstance
  have _h876 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (Countable (sp8)) ↔ (Countable (ℕ → Bool)) ∧ (Countable (OnePoint (WithDiscreteTopology ℝ))))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk (sp8) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2) : Cardinal.mk (sp8) ≤ Cardinal.continuum)) fact256 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp8)) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.WeightAtMostContinuum (sp8))) fact264 fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h883 : Nonempty (ℕ → Bool) := inferInstance
  have _h884 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic91 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologicalSpace.MetrizableSpace (sp8)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h887 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologicalSpace.SeparableSpace (sp8)) → (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h890 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(FirstCountableTopology (sp8)) :=
  have _h893 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((FirstCountableTopology (sp8)) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact296 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic97 (TopologyByExample.CorsonCompactSpace (sp8)) (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (sp8))) fact489 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : FrechetUrysohnSpace (sp8) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp8)) (FrechetUrysohnSpace (sp8)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)) : FrechetUrysohnSpace (sp8))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : FirstCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : SequentialSpace (sp8) :=
  propLogic130 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) → (SequentialSpace (sp8))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) → (SequentialSpace (sp8))))) fact340 fact331 fact493 fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : SecondCountableTopology (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp8))) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp8))))) fact340 fact331 fact497 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : TopologyByExample.RadialSpace (sp8) :=
  propLogic11 (FrechetUrysohnSpace (sp8)) (TopologyByExample.RadialSpace (sp8)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)) : TopologyByExample.RadialSpace (sp8))) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : SeqCompactSpace (sp8) :=
  propLogic97 (SeqCompactSpace (sp8)) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : SeqCompactSpace (sp8))) fact299 fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h924 : Nonempty (ℕ → Bool) := inferInstance
  have _h925 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : T2Space (sp8) :=
  propLogic97 (T2Space (sp8)) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : T2Space (sp8))) fact331 fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp8)) (SeqCompactSpace (sp8)) (T2Space (sp8)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)) : ¬(SeqCompactSpace (sp8)))) fact502 fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h932 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((PerfectlyNormalSpace (sp8)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : T1Space (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic95 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace (sp8)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp8)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (ℕ → Bool))))) fact397 fact506 fact493 fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic21 (CompletelyNormalSpace (sp8)) (TopologyByExample.HereditarilyParacompactSpace (sp8)) (T2Space (sp8)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp8)) : CompletelyNormalSpace (sp8))) fact502 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h945 : Nonempty (ℕ → Bool) := inferInstance
  have _h946 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HereditarilySeparableSpace (sp8)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp8)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h949 : Nonempty (ℕ → Bool) := inferInstance
  have _h950 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ZeroDimensionalSpace (sp8) :=
  propLogic97 (ZeroDimensionalSpace (sp8)) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ZeroDimensionalSpace (sp8))) fact512 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h957 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((ExtremallyDisconnected (sp8)) → (ExtremallyDisconnected (ℕ → Bool))))) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h960 : Nonempty (ℕ → Bool) := inferInstance
  have _h961 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.FSpace (sp8)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp8)) → (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h964 : Nonempty (ℕ → Bool) := inferInstance
  have _h965 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)))) fact364 fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h968 : Nonempty (ℕ → Bool) := inferInstance
  have _h969 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic91 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.DyadicSpace (sp8)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic97 (TopologyByExample.EberleinCompactSpace (sp8)) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.EberleinCompactSpace (sp8))) fact518 fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(PreconnectedSpace Bool) :=
  propLogic103 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact328 fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic66 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(PreconnectedSpace (sp8)) :=
  have _h980 : Nonempty (ℕ → Bool) := inferInstance
  have _h981 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (PreconnectedSpace (sp8)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : CompactSpace (sp8) :=
  propLogic97 (CompactSpace (sp8)) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : CompactSpace (sp8))) fact340 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(SecondCountableTopology (sp0)) :=
  have _h989 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.Helly.Space)))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(Countable (sp0)) :=
  have _h995 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h996 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (Countable (sp0)) ↔ (Countable TopologyByExample.Helly.Space) ∧ (Countable (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum))) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp0) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (h1 := h1) (h2 := h2) : Cardinal.mk (sp0) ≤ Cardinal.continuum)) fact531 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic49 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact536 fact537 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic153 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan)))) fact539 fact540 fact541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp0)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : TopologyByExample.WeightAtMostContinuum (sp0))) fact538 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h1019 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1020 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic15 (TopologicalSpace.SeparableSpace (sp0)) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : TopologicalSpace.SeparableSpace (sp0))) fact549 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic17 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic17 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic51 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact557 fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic52 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) fact555 fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ↔ (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan))) fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(FirstCountableTopology (sp0)) :=
  have _h1041 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic108 _ _ ((«conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)))) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h1047 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1048 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic0 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic66 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ↔ (SequentialSpace TopologyByExample.CompactFranklinRajagopalan))) fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(SequentialSpace (sp0)) :=
  have _h1056 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1057 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.Helly.Space)) ∧ ((SequentialSpace (sp0)) → (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)) : ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan)))) fact540 fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic109 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)))) fact570 fact571 fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h1066 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1067 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact576 fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic17 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan)) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic70 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ↔ (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : SeqCompactSpace (sp0) :=
  propLogic15 (SeqCompactSpace (sp0)) (SeqCompactSpace TopologyByExample.Helly.Space) (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : SeqCompactSpace (sp0))) fact578 fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : T1Space TopologyByExample.Helly.Space :=
  propLogic17 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic31 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Countable TopologyByExample.Helly.Space)) fact583 fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic31 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)) : DiscreteTopology TopologyByExample.Helly.Space)) fact576 fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space)) fact582 fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h1094 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1095 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic33 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic11 (T2Space TopologyByExample.CompactFranklinRajagopalan) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : T2Space (sp0) :=
  propLogic15 (T2Space (sp0)) (T2Space TopologyByExample.Helly.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : T2Space (sp0))) fact537 fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp0)) (SeqCompactSpace (sp0)) (T2Space (sp0)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)) : ¬(SeqCompactSpace (sp0)))) fact589 fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h1104 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.Helly.Space)))) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact537 fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h1109 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1110 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h1113 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.Helly.Space)))) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h1116 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1117 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic63 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)) : Countable TopologyByExample.Helly.Space)) fact536 fact537 fact574 fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h1122 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1123 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space)) fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)) : LocallyConnectedSpace TopologyByExample.Helly.Space)) fact599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact600 fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h1132 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1133 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.Helly.Space) ∧ (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space)) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic15 (RegularSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)) : RegularSpace TopologyByExample.Helly.Space)) fact537 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic35 (PreirreducibleSpace TopologyByExample.Helly.Space) (IndiscreteTopology TopologyByExample.Helly.Space) (RegularSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space)) : IndiscreteTopology TopologyByExample.Helly.Space)) fact607 fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.Helly.Space) (ExtremallyDisconnected TopologyByExample.Helly.Space) (PreirreducibleSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space)) : PreirreducibleSpace TopologyByExample.Helly.Space)) fact605 fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h1150 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((ExtremallyDisconnected (sp0)) → (ExtremallyDisconnected TopologyByExample.Helly.Space)))) fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic0 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)) : SecondCountableTopology TopologyByExample.Helly.Space)) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic36 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) fact536 fact537 fact612 fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h1159 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1160 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))))) fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h1164 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h1163 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h1164 fact545
  exact h1163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h1165 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1166 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : ((CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)))) fact536 fact616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact574 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h1171 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1172 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact583 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h1177 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1178 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact549 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h1183 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1184 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic17 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : PreconnectedSpace (sp0) :=
  propLogic15 (PreconnectedSpace (sp0)) (PreconnectedSpace TopologyByExample.Helly.Space) (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : PreconnectedSpace (sp0))) fact605 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  have _h1194 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic11 (CompactSpace TopologyByExample.CompactFranklinRajagopalan) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : CompactSpace (sp0) :=
  propLogic15 (CompactSpace (sp0)) (CompactSpace TopologyByExample.Helly.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) : CompactSpace (sp0))) fact536 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : ¬(SecondCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) (SecondCountableTopology TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : ¬(SecondCountableTopology (sp6)) :=
  have _h1201 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.FranklinCompact.Space)))) fact630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(Countable (sp6)) :=
  have _h1205 : Nonempty (ℕ → Bool) := inferInstance
  have _h1206 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic89 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Countable (sp6)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.FranklinCompact.Space))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic97 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact256 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic97 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact264 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h1213 : Nonempty (ℕ → Bool) := inferInstance
  have _h1214 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic91 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : TopologicalSpace.SeparableSpace Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic70 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic97 (TopologicalSpace.SeparableSpace (sp6)) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologicalSpace.SeparableSpace (sp6))) fact638 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)) : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(FirstCountableTopology (sp6)) :=
  have _h1227 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space)))) fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h1231 : Nonempty (ℕ → Bool) := inferInstance
  have _h1232 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic99 _ _ _ ((«conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace (ℕ → Bool))) ∧ ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic0 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : SequentialSpace (sp6) :=
  propLogic130 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp6))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp6))))) fact340 fact331 fact493 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic131 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp6))) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp6))))) fact340 fact331 fact497 fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : SeqCompactSpace (sp6) :=
  propLogic97 (SeqCompactSpace (sp6)) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace (sp6))) fact299 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h1242 : Nonempty (ℕ → Bool) := inferInstance
  have _h1243 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic93 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : T2Space (sp6) :=
  propLogic97 (T2Space (sp6)) (T2Space TopologyByExample.FranklinCompact.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : T2Space (sp6))) fact331 fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact649 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h1252 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h1255 : Nonempty (ℕ → Bool) := inferInstance
  have _h1256 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)))) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h1259 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyNormalSpace (sp6)) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h1262 : Nonempty (ℕ → Bool) := inferInstance
  have _h1263 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h1266 : Nonempty (ℕ → Bool) := inferInstance
  have _h1267 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic89 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ZeroDimensionalSpace (sp6) :=
  propLogic97 (ZeroDimensionalSpace (sp6)) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace (sp6))) fact512 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h1272 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected (ℕ → Bool))))) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h1275 : Nonempty (ℕ → Bool) := inferInstance
  have _h1276 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h1280 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h1279 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) h1280 fact399
  exact h1279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h1281 : Nonempty (ℕ → Bool) := inferInstance
  have _h1282 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic137 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact367 fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h1285 : Nonempty (ℕ → Bool) := inferInstance
  have _h1286 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic91 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h1289 : Nonempty (ℕ → Bool) := inferInstance
  have _h1290 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic91 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h1293 : Nonempty (ℕ → Bool) := inferInstance
  have _h1294 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic91 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : ¬(PreconnectedSpace (sp6)) :=
  have _h1297 : Nonempty (ℕ → Bool) := inferInstance
  have _h1298 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic89 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PreconnectedSpace (sp6)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.FranklinCompact.Space))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : CompactSpace (sp6) :=
  propLogic97 (CompactSpace (sp6)) (CompactSpace TopologyByExample.FranklinCompact.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) : CompactSpace (sp6))) fact340 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(Countable Circle) :=
  propLogic12 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact669 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(Countable (Circle × Circle)) :=
  have _h1313 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1314 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic122 _ _ ((«conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)) : (Countable (Circle × Circle)) ↔ (Countable Circle) ∧ (Countable Circle))) fact672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(Finite (Circle × Circle)) :=
  propLogic2 (Countable (Circle × Circle)) (Finite (Circle × Circle)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Circle × Circle)) : Countable (Circle × Circle))) fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(Finite (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (Finite (sp9)) ↔ (Finite (Circle × Circle)) ∧ (Finite (Circle × Circle)))) fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : T1Space Circle :=
  propLogic17 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : T1Space (Circle × Circle) :=
  propLogic121 (T1Space Circle) (T1Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)) : T1Space (Circle × Circle))) fact678 fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : T1Space (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (T1Space (sp9)) ↔ (T1Space (Circle × Circle)) ∧ (T1Space (Circle × Circle)))) fact679 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : LocallyPathConnectedSpace Circle :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace Circle) (LocallyPathConnectedSpace Circle) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)) : LocallyPathConnectedSpace Circle)) fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact683 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic51 (DiscreteTopology Circle) (LocallyPathConnectedSpace Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact682 fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h1335 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1336 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic122 _ _ ((«conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)) : (TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace Circle) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Circle))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.TotallyPathDisconnectedSpace (sp9)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)))) fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(Countable (sp9)) :=
  propLogic75 (Countable (sp9)) (T1Space (sp9)) (TopologyByExample.TotallyPathDisconnectedSpace (sp9)) (fun _ _ ↦ («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp9)) : TopologyByExample.TotallyPathDisconnectedSpace (sp9))) fact680 fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic45 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact683 fact677 fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic121 (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum)) fact690 fact690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic177 _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (Cardinal.mk (sp9) ≤ Cardinal.continuum) ↔ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact691 fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact693 fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic121 (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.WeightAtMostContinuum (Circle × Circle))) fact696 fact696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp9)) ↔ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact697 fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic121 (TopologicalSpace.MetrizableSpace Circle) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.MetrizableSpace (Circle × Circle))) fact676 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp9)) ↔ (TopologicalSpace.MetrizableSpace (Circle × Circle)) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact699 fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : TopologicalSpace.SeparableSpace Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic121 (TopologicalSpace.SeparableSpace Circle) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.SeparableSpace (Circle × Circle))) fact701 fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp9)) ↔ (TopologicalSpace.SeparableSpace (Circle × Circle)) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact702 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)) : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic177 _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact704 fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : FirstCountableTopology (Circle × Circle) :=
  propLogic121 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact689 fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : FirstCountableTopology (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp9)) ↔ (FirstCountableTopology (Circle × Circle)) ∧ (FirstCountableTopology (Circle × Circle)))) fact706 fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic11 (FirstCountableTopology (Circle × Circle)) (FrechetUrysohnSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)) : FrechetUrysohnSpace (Circle × Circle))) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : FrechetUrysohnSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (FrechetUrysohnSpace (sp9)) ↔ (FrechetUrysohnSpace (Circle × Circle)) ∧ (FrechetUrysohnSpace (Circle × Circle)))) fact708 fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : SequentialSpace (Circle × Circle) :=
  propLogic123 _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)) : ((SequentialSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace Circle) → (SequentialSpace (Circle × Circle))))) fact683 fact677 fact689 fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : SequentialSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (SequentialSpace (sp9)) ↔ (SequentialSpace (Circle × Circle)) ∧ (SequentialSpace (Circle × Circle)))) fact712 fact712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic124 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))))) fact683 fact677 fact715 fact715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp9)) ↔ (TopologyByExample.CountablyTightSpace (Circle × Circle)) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact716 fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic11 (FrechetUrysohnSpace (Circle × Circle)) (TopologyByExample.RadialSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)) : TopologyByExample.RadialSpace (Circle × Circle))) fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : TopologyByExample.RadialSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp9)) ↔ (TopologyByExample.RadialSpace (Circle × Circle)) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact718 fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact711 fact693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : SeqCompactSpace (Circle × Circle) :=
  propLogic121 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact720 fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : SeqCompactSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp9)) ↔ (SeqCompactSpace (Circle × Circle)) ∧ (SeqCompactSpace (Circle × Circle)))) fact721 fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact683 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic54 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact723 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h1414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1415 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic145 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence Circle)))) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic84 _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp9)) → (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : T2Space (Circle × Circle) :=
  propLogic121 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact677 fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic57 (TopologyByExample.ContainsBetaNat (Circle × Circle)) (SeqCompactSpace (Circle × Circle)) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)) : ¬(SeqCompactSpace (Circle × Circle)))) fact727 fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic178 _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat (sp9)) → (TopologyByExample.ContainsBetaNat (Circle × Circle)) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact728 fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : PerfectlyNormalSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic126 _ _ _ _ _ ((«conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (SecondCountableTopology Circle) → (PerfectlyNormalSpace (Circle × Circle))))) fact683 fact677 fact730 fact683 fact677 fact730 fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : PerfectlyNormalSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp9)) ↔ (PerfectlyNormalSpace (Circle × Circle)) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact731 fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)) : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle))) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp9)) ↔ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact733 fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic17 (CompletelyNormalSpace (Circle × Circle)) (PerfectlyNormalSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)) : CompletelyNormalSpace (Circle × Circle))) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : CompletelyNormalSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp9)) ↔ (CompletelyNormalSpace (Circle × Circle)) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact735 fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic127 _ _ _ ((«conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)) : ((TopologyByExample.HereditarilySeparableSpace Circle) → (SecondCountableTopology Circle) → (TopologyByExample.HereditarilySeparableSpace (Circle × Circle))) ∧ ((SecondCountableTopology Circle) → (TopologyByExample.HereditarilySeparableSpace Circle) → (TopologyByExample.HereditarilySeparableSpace (Circle × Circle))))) fact714 fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp9)) ↔ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact737 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic31 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact681 fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h1446 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1447 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic122 _ _ ((«conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)) : (TopologyByExample.ScatteredSpace (Circle × Circle)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace Circle))) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp9)) ↔ (TopologyByExample.ScatteredSpace (Circle × Circle)) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ¬(PreirreducibleSpace Circle) :=
  propLogic35 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact677 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(IndiscreteTopology Circle) :=
  propLogic2 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic5 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact743 fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h1462 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1463 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic122 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp9)) ↔ (ZeroDimensionalSpace (Circle × Circle)) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact743 fact744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h1470 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic108 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)) : ((ExtremallyDisconnected (Circle × Circle)) → (ExtremallyDisconnected Circle)))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp9)) ↔ (ExtremallyDisconnected (Circle × Circle)) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact752 fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic59 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact754 fact677 fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h1483 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1484 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic146 _ _ ((«conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)) : ((TopologyByExample.FSpace (Circle × Circle)) → (TopologyByExample.FSpace Circle)) ∧ ((TopologyByExample.FSpace (Circle × Circle)) → (TopologyByExample.FSpace Circle)))) fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic81 _ _ ((«conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp9)) ↔ (TopologyByExample.FSpace (Circle × Circle)) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : CompactSpace (Circle × Circle) :=
  propLogic121 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact683 fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h1491 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1492 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic128 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ ((CompactSpace Circle) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)))) fact683 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic179 _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : ((CompactSpace (Circle × Circle)) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (Circle × Circle)) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ ((CompactSpace (Circle × Circle)) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact758 fact758 fact760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic121 (TopologyByExample.DyadicSpace Circle) (TopologyByExample.DyadicSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.DyadicSpace (Circle × Circle))) fact723 fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : TopologyByExample.DyadicSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp9)) ↔ (TopologyByExample.DyadicSpace (Circle × Circle)) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact762 fact762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact683 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic121 (TopologyByExample.EberleinCompactSpace Circle) (TopologyByExample.EberleinCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.EberleinCompactSpace (Circle × Circle))) fact764 fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp9)) ↔ (TopologyByExample.EberleinCompactSpace (Circle × Circle)) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact765 fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic121 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact767 fact767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp9)) ↔ (TopologyByExample.CorsonCompactSpace (Circle × Circle)) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact768 fact768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ¬(PreconnectedSpace (sp9)) :=
  have h1513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1513
  have h1514 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1514
  have _h1512 : Nonempty (Circle × Circle) := inferInstance
  have h1516 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1516
  have h1517 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1517
  have _h1515 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ ((«conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp9)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : CompactSpace (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (CompactSpace (sp9)) ↔ (CompactSpace (Circle × Circle)) ∧ (CompactSpace (Circle × Circle)))) fact758 fact758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : T2Space (sp9) :=
  propLogic177 _ _ ((«conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)) : (T2Space (sp9)) ↔ (T2Space (Circle × Circle)) ∧ (T2Space (Circle × Circle)))) fact727 fact727
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact3, fact13, fact14, fact15, fact18, fact12, fact20, fact21, fact24, fact25, fact36, fact38, fact43, fact45, fact51, fact54, fact57, fact61, fact63, fact66, fact72, fact75, fact78, fact83, fact85, fact88, fact89, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact3) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact18) (dec_false fact12) (dec_false fact20) (dec_false fact21) (dec_false fact24) (dec_false fact25) (dec_false fact36) (dec_true fact38) (dec_true fact43) (dec_true fact45) (dec_false fact51) (dec_false fact54) (dec_false fact57) (dec_true fact61) (dec_false fact63) (dec_true fact66) (dec_true fact72) (dec_false fact75) (dec_false fact78) (dec_false fact83) (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact91, fact93⟩, realises23⟩
-- 0000000000011100010110010000: closed-ordinal-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) := ⟨fact96, fact107, fact108, fact94, fact109, fact111, fact110, fact105, fact114, fact113, fact112, fact115, fact117, fact118, fact119, fact106, fact104, fact100, fact120, fact116, fact122, fact124, fact123, fact97, fact125, fact127, fact126, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.ClosedOrdinalCPlus.Space) = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  Core.mk_realises 10106880 (dec_false fact96) (dec_false fact107) (dec_false fact108) (dec_false fact94) (dec_false fact109) (dec_false fact111) (dec_false fact110) (dec_false fact105) (dec_false fact114) (dec_false fact113) (dec_false fact112) (dec_true fact115) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact106) (dec_false fact104) (dec_true fact100) (dec_false fact120) (dec_true fact116) (dec_true fact122) (dec_false fact124) (dec_false fact123) (dec_true fact97) (dec_false fact125) (dec_false fact127) (dec_false fact126) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedOrdinalCPlus.Space), inferInstance, ⟨fact102, fact98⟩, realises24⟩
-- 0000000011111100000010000010: product(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact131, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact142, fact143, fact147, fact148, fact152, fact153, fact156, fact157, fact162, fact161, fact163, fact164, fact166, fact167, fact168, fact169, fact170, fact172, fact141, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  Core.mk_realises 68173568 (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact142) (dec_true fact143) (dec_true fact147) (dec_true fact148) (dec_true fact152) (dec_true fact153) (dec_false fact156) (dec_false fact157) (dec_false fact162) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_true fact141) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact176, fact155⟩, realises34⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact181, fact185, fact188, fact195, fact199, fact184, fact200, fact203, fact206, fact210, fact212, fact214, fact215, fact219, fact220, fact221, fact223, fact224, fact226, fact228, fact230, fact232, fact233, fact236, fact238, fact240, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false fact181) (dec_false fact185) (dec_false fact188) (dec_true fact195) (dec_false fact199) (dec_false fact184) (dec_false fact200) (dec_false fact203) (dec_false fact206) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact223) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_true fact230) (dec_false fact232) (dec_false fact233) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact244, fact246⟩, realises55⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact249, fact254, fact260, fact271, fact275, fact253, fact277, fact284, fact287, fact288, fact291, fact295, fact302, fact304, fact310, fact311, fact314, fact315, fact318, fact321, fact327, fact334, fact339, fact341, fact343, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false fact249) (dec_false fact254) (dec_true fact260) (dec_true fact271) (dec_false fact275) (dec_false fact253) (dec_false fact277) (dec_false fact284) (dec_false fact287) (dec_false fact288) (dec_false fact291) (dec_true fact295) (dec_true fact302) (dec_true fact304) (dec_false fact310) (dec_false fact311) (dec_false fact314) (dec_true fact315) (dec_false fact318) (dec_false fact321) (dec_false fact327) (dec_false fact334) (dec_false fact339) (dec_true fact341) (dec_false fact343) (dec_false fact346) (dec_false fact347) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact349, fact350⟩, realises77⟩
-- 0011000001101100000110000000: sum(fort-uncountable, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact352, fact359, fact363, fact370, fact371, fact358, fact373, fact374, fact376, fact381, fact384, fact386, fact390, fact392, fact395, fact398, fact401, fact402, fact404, fact407, fact411, fact414, fact417, fact419, fact422, fact428, fact430, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  Core.mk_realises 1586700 (dec_false fact352) (dec_false fact359) (dec_true fact363) (dec_true fact370) (dec_false fact371) (dec_false fact358) (dec_false fact373) (dec_false fact374) (dec_false fact376) (dec_true fact381) (dec_true fact384) (dec_false fact386) (dec_true fact390) (dec_true fact392) (dec_false fact395) (dec_false fact398) (dec_false fact401) (dec_false fact402) (dec_false fact404) (dec_true fact407) (dec_true fact411) (dec_false fact414) (dec_false fact417) (dec_false fact419) (dec_false fact422) (dec_false fact428) (dec_false fact430) (dec_false fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact432, fact433⟩, realises86⟩
-- 0011000011111100000000000011: uniform-cone(todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) := ⟨fact437, fact441, fact443, fact445, fact447, fact440, fact448, fact449, fact451, fact452, fact453, fact454, fact455, fact456, fact458, fact460, fact463, fact462, fact465, fact466, fact467, fact469, fact468, fact471, fact472, fact473, fact450, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  Core.mk_realises 201342732 (dec_false fact437) (dec_false fact441) (dec_true fact443) (dec_true fact445) (dec_false fact447) (dec_false fact440) (dec_false fact448) (dec_false fact449) (dec_true fact451) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_false fact458) (dec_false fact460) (dec_false fact463) (dec_false fact462) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact469) (dec_false fact468) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact450) (dec_true fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact476, fact461⟩, realises90⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact491, fact494, fact498, fact499, fact500, fact501, fact503, fact504, fact509, fact508, fact510, fact511, fact513, fact514, fact515, fact516, fact517, fact519, fact490, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact491) (dec_true fact494) (dec_true fact498) (dec_true fact499) (dec_true fact500) (dec_true fact501) (dec_false fact503) (dec_false fact504) (dec_false fact509) (dec_false fact508) (dec_false fact510) (dec_false fact511) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact519) (dec_true fact490) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact523, fact502⟩, realises95⟩
-- 0011011000001100000000000001: product(helly-space, uniform-cone(compact-franklin-rajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), @OrderTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (PreconnectedSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact527, fact529, fact535, fact544, fact548, fact553, fact554, fact562, fact566, fact569, fact573, fact565, fact581, fact587, fact590, fact591, fact593, fact594, fact595, fact597, fact602, fact611, fact615, fact617, fact619, fact621, fact623, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  Core.mk_realises 134230124 (dec_false fact527) (dec_false fact529) (dec_true fact535) (dec_true fact544) (dec_false fact548) (dec_true fact553) (dec_true fact554) (dec_false fact562) (dec_false fact566) (dec_false fact569) (dec_false fact573) (dec_false fact565) (dec_true fact581) (dec_true fact587) (dec_false fact590) (dec_false fact591) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact597) (dec_false fact602) (dec_false fact611) (dec_false fact615) (dec_false fact617) (dec_false fact619) (dec_false fact621) (dec_false fact623) (dec_true fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), inferInstance, ⟨fact628, fact589⟩, realises120⟩
-- 0011011001101100000010000000: product(cantor-set, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact632, fact633, fact634, fact635, fact636, fact639, fact640, fact642, fact644, fact645, fact646, fact643, fact647, fact648, fact650, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact661, fact662, fact663, fact664, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  Core.mk_realises 1062508 (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_true fact639) (dec_true fact640) (dec_false fact642) (dec_false fact644) (dec_true fact645) (dec_true fact646) (dec_false fact643) (dec_true fact647) (dec_true fact648) (dec_false fact650) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact666, fact649⟩, realises125⟩
-- 0011011111111100000000000001: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space) := ⟨fact612, fact528, fact531, fact538, fact547, fact549, fact583, fact574, fact575, fact576, fact667, fact668, fact578, fact586, fact613, fact546, fact592, fact545, fact524, fact596, fact601, fact610, fact614, fact616, fact618, fact620, fact622, fact605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  Core.mk_realises 134234092 (dec_false fact612) (dec_false fact528) (dec_true fact531) (dec_true fact538) (dec_false fact547) (dec_true fact549) (dec_true fact583) (dec_true fact574) (dec_true fact575) (dec_true fact576) (dec_true fact667) (dec_true fact668) (dec_true fact578) (dec_true fact586) (dec_false fact613) (dec_false fact546) (dec_false fact592) (dec_false fact545) (dec_false fact524) (dec_false fact596) (dec_false fact601) (dec_false fact610) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_false fact620) (dec_false fact622) (dec_true fact605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, ⟨fact536, fact537⟩, realises130⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact675, fact688, fact692, fact698, fact700, fact703, fact705, fact707, fact709, fact713, fact717, fact719, fact722, fact726, fact729, fact732, fact734, fact736, fact738, fact741, fact748, fact751, fact757, fact761, fact763, fact766, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact675) (dec_false fact688) (dec_true fact692) (dec_true fact698) (dec_true fact700) (dec_true fact703) (dec_true fact705) (dec_true fact707) (dec_true fact709) (dec_true fact713) (dec_true fact717) (dec_true fact719) (dec_true fact722) (dec_true fact726) (dec_false fact729) (dec_true fact732) (dec_true fact734) (dec_true fact736) (dec_true fact738) (dec_false fact741) (dec_false fact748) (dec_false fact751) (dec_false fact757) (dec_false fact761) (dec_true fact763) (dec_true fact766) (dec_true fact769) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact771, fact772⟩, realises135⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
