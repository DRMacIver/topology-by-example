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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalityBoundCoverage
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
public import TopologyByExample.Theorems.HasClosedPoint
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(SecondCountableTopology (sp1)) :=
  have _h7 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic45 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp1)) :=
  propLogic1 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic0 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(Countable (sp1)) :=
  have _h15 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h16 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (Countable (sp1)) ↔ (Countable TopologyByExample.LexicographicIntervalCantor.Space) ∧ (Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h19 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h20 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic79 (TopologyByExample.WeightAtMostContinuum (sp1)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.WeightAtMostContinuum (sp1))) fact10 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact13 fact14 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h29 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h30 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h33 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic45 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h36 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(FirstCountableTopology (sp1)) :=
  have _h39 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic45 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic3 (T1Space TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : T1Space TopologyByExample.LexicographicIntervalCantor.Space)) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h46 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h45 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic51 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h46 fact23 fact15
  exact h45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic80 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact22 fact24 fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic1 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic66 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact14 fact11 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(SequentialSpace (sp1)) :=
  have _h52 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h53 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h56 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h57 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h63 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h60 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) h63 fact31 fact33
    exact h60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic4 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h67 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h64 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic11 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h67 fact23 fact35
    exact h64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : SeqCompactSpace (sp1) :=
  propLogic79 (SeqCompactSpace (sp1)) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : SeqCompactSpace (sp1))) fact34 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h70 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h71 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic82 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : T2Space (sp1) :=
  propLogic79 (T2Space (sp1)) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : T2Space (sp1))) fact21 fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact40 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic3 (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact43 fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h86 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h90 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h89 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic83 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h90 fact13 fact23 fact15
  exact h89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h91 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h92 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact35 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∨ (DiscreteTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∨ (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact49 fact22 fact50 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h104 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h103 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h104 fact23
    exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact14 fact54 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h108 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact11 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h113 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h114 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h119 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h118 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic11 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h119 fact23 fact60
    exact h118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact61 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h121 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h122 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic14 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact21 fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h129 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic34 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact13 fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact68 fact14 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h138 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h139 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h142 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h141 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h142 fact53
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h146 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h145 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic51 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h146 fact23 fact15
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h148 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h149 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact11 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h156 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h157 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h160 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h161 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(PreconnectedSpace (sp1)) :=
  have _h164 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h165 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (PreconnectedSpace (sp1)) ↔ (PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : CompactSpace (sp1) :=
  propLogic79 (CompactSpace (sp1)) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CompactSpace (sp1))) fact32 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(Finite (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Finite (sp3)) ↔ (Finite TopologyByExample.CompactSupercontinuumStar.Space) ∧ (Finite TopologyByExample.FranklinCompact.Space))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact91 fact88 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact88 fact90 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(Countable (sp3)) :=
  propLogic1 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact91 fact88 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact91 fact88 fact89 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(FirstCountableTopology (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : SequentialSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space))) fact106 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space))) fact109 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact110 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact106 fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact116 fact117 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : SeqCompactSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) fact115 fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact91 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic16 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact106 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact121 fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact126 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic14 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)))) fact128 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact114 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact117 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space))) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact141 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic41 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact140 fact88 fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Subsingleton TopologyByExample.CompactSupercontinuumStar.Space)) fact88 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact141 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic42 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) fact91 fact88 fact84 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h291 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h290 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) h291 fact109 fact98
  exact h290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact91 fact116 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact116 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact158 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(PreconnectedSpace (sp3)) :=
  have _h310 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h311 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : CompactSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space))) fact91 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : T2Space (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.CompactSupercontinuumStar.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space))) fact88 fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T1Space TopologyByExample.SineInsertionConstruction.Space)) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h322 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h321 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic24 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h322 fact170 fact171
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic21 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact169 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(Finite (sp2)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Finite (sp2)) ↔ (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (Finite TopologyByExample.SineInsertionConstruction.Space))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(Countable (sp2)) :=
  propLogic1 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic4 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic30 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact179 fact180 fact181 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space))) fact186 fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic21 (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact186 fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact180 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space))) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact193 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic34 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact178 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic24 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact180 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact197 fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(FirstCountableTopology (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic33 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact197 fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(SequentialSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (SequentialSpace TopologyByExample.SineInsertionConstruction.Space))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space))) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic77 (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact197 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic29 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact180 fact181 fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space))) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(SeqCompactSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic34 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space)) fact211 fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)) fact213 fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic86 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space)))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic83 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact180 fact181 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) : DiscreteTopology TopologyByExample.SineInsertionConstruction.Space)) fact170 fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic71 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact169 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T2Space TopologyByExample.SineInsertionConstruction.Space)) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic58 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact211 fact229 fact212 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space)) fact170 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : RegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact235 fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space))) fact237 fact229 fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space))) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)))) fact180 fact211 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact193 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(PreconnectedSpace (sp2)) :=
  have _h448 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h449 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : CompactSpace (sp2) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (CompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact180 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : T2Space (sp2) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (T2Space TopologyByExample.SineInsertionConstruction.Space))) fact181 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)) : ((SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (SecondCountableTopology TopologyByExample.OmegaOne)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(SecondCountableTopology (sp6)) :=
  have _h463 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(Finite (sp6)) :=
  propLogic1 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(Countable (sp6)) :=
  have _h467 : Nonempty (ℕ → Bool) := inferInstance
  have _h468 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Countable (sp6)) ↔ (Countable (ℕ → Bool)) ∧ (Countable (OnePoint TopologyByExample.OmegaOne)))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic79 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact258 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : Finite Bool :=
  have h479 : Finite Bool := inferInstance
  let : Finite Bool := h479
  (by
    let X := Bool
    let h_finite := h479
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h488 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h487 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h488 fact266
    exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic7 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne))) fact265 fact269 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic79 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact264 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h497 : Nonempty (ℕ → Bool) := inferInstance
  have _h498 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h503 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologicalSpace.SeparableSpace (sp6)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h508 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact282 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact280 fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(FirstCountableTopology (sp6)) :=
  have _h519 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : T1Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h533 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h532 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic51 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h533 fact292 fact285
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : SeqCompactSpace Bool :=
  propLogic35 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact294 fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : SeqCompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact297 fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic80 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((T1Space (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact291 fact293 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic1 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(SequentialSpace (sp6)) :=
  have _h549 : Nonempty (ℕ → Bool) := inferInstance
  have _h550 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SequentialSpace (sp6)) → (SequentialSpace (ℕ → Bool))) ∧ ((SequentialSpace (sp6)) → (SequentialSpace (OnePoint TopologyByExample.OmegaOne))))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h553 : Nonempty (ℕ → Bool) := inferInstance
  have _h554 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : SeqCompactSpace (sp6) :=
  propLogic79 (SeqCompactSpace (sp6)) (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : SeqCompactSpace (sp6))) fact297 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h561 : Nonempty (ℕ → Bool) := inferInstance
  have _h562 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : T2Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : T2Space (sp6) :=
  propLogic79 (T2Space (sp6)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : T2Space (sp6))) fact309 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact310 fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h571 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact282 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h578 : Nonempty (ℕ → Bool) := inferInstance
  have _h579 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : FirstCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(Subsingleton Bool) :=
  have h588 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h588
  (by
    let X := Bool
    let h_nontrivial := h588
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology (OnePoint TopologyByExample.OmegaOne))) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∨ (DiscreteTopology (ℕ → Bool))))) fact273 fact291 fact317 fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne))) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h596 : Nonempty (ℕ → Bool) := inferInstance
  have _h597 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h602 : Nonempty (ℕ → Bool) := inferInstance
  have _h603 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic35 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact328 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic19 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact267 fact329 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact330 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ZeroDimensionalSpace (sp6) :=
  propLogic79 (ZeroDimensionalSpace (sp6)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ZeroDimensionalSpace (sp6))) fact327 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic20 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact297 fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic21 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact309 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h622 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected (ℕ → Bool))))) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic22 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact337 fact309 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h631 : Nonempty (ℕ → Bool) := inferInstance
  have _h632 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h635 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h634 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) h635 fact320
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)) : ∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h639 : Nonempty (ℕ → Bool) := inferInstance
  have _h640 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h649 : Nonempty (ℕ → Bool) := inferInstance
  have _h650 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h653 : Nonempty (ℕ → Bool) := inferInstance
  have _h654 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(PreconnectedSpace Bool) :=
  propLogic93 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact287 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(PreconnectedSpace (sp6)) :=
  have _h661 : Nonempty (ℕ → Bool) := inferInstance
  have _h662 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PreconnectedSpace (sp6)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OmegaOne)))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : CompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : CompactSpace (sp6) :=
  propLogic79 (CompactSpace (sp6)) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : CompactSpace (sp6))) fact351 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(Finite (sp8)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Finite (sp8)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (Ultrafilter ℕ)))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : CompactSpace (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompactSpace (sp8)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (Ultrafilter ℕ)))) fact351 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(SeqCompactSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (Ultrafilter ℕ)))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(Countable (sp8)) :=
  propLogic70 (CompactSpace (sp8)) (Countable (sp8)) (SeqCompactSpace (sp8)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp8)) : SeqCompactSpace (sp8))) fact355 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic27 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact359 fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum))) fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : RegularSpace (Ultrafilter ℕ) :=
  propLogic9 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact364 fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic11 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact363 fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)))) fact264 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic0 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.MetrizableSpace (sp8)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)))) fact374 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact376 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic28 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (CompactSpace (Ultrafilter ℕ)) (FirstCountableTopology (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) fact354 fact364 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(FirstCountableTopology (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (Ultrafilter ℕ)))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic29 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact354 fact364 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic1 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FrechetUrysohnSpace (sp8)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (Ultrafilter ℕ)))) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic24 (CountablyCompactSpace (Ultrafilter ℕ)) (SequentialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact384 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(SequentialSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (SequentialSpace (sp8)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (Ultrafilter ℕ)))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic4 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic0 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic0 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic30 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact388 fact354 fact364 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic31 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CountablyTightSpace (sp8)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.RadialSpace (sp8)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (Ultrafilter ℕ)))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic82 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (Ultrafilter ℕ)))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic33 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact364 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilyParacompactSpace (sp8)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)))) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompletelyNormalSpace (sp8)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (Ultrafilter ℕ)))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)))) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic35 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact387 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic3 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic19 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact364 fact405 fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ZeroDimensionalSpace (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ZeroDimensionalSpace (sp8)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)))) fact327 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ExtremallyDisconnected (sp8)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)))) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.FSpace (sp8)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h768 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h767 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) h768 fact369
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)))) fact351 fact354 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic34 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact387 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic36 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact390 fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.DyadicSpace (sp8)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (Ultrafilter ℕ)))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic24 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact377 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact363 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)))) fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Bool)) : TopologyByExample.ScatteredSpace Bool)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : T0Space Bool :=
  propLogic4 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (Bool)) : T0Space Bool)) fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : TotallySeparatedSpace Bool :=
  propLogic26 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)) : TotallySeparatedSpace Bool)) fact326 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : TotallyDisconnectedSpace Bool :=
  propLogic3 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)) : TotallyDisconnectedSpace Bool)) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (Bool)) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : TotallyDisconnectedSpace (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TotallyDisconnectedSpace (sp8)) ↔ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (Ultrafilter ℕ)))) fact424 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(DiscreteTopology (sp8)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (DiscreteTopology (sp8)) ↔ (DiscreteTopology (ℕ → Bool)) ∧ (DiscreteTopology (Ultrafilter ℕ)))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(PreconnectedSpace (sp8)) :=
  propLogic21 (PreconnectedSpace (sp8)) (DiscreteTopology (sp8)) (TotallyDisconnectedSpace (sp8)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp8)) : DiscreteTopology (sp8))) fact425 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : T2Space (sp8) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (T2Space (sp8)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (Ultrafilter ℕ)))) fact309 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(Finite (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Finite (sp5)) ↔ (Finite TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (Finite unitInterval))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h815 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h814 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic97 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h815 fact434 fact433 fact435
  exact h814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h816 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h813 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic51 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h816 fact433 fact436
  exact h813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.SeparableSpace unitInterval))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(Countable (sp5)) :=
  propLogic1 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h823 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h822 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h823 fact433
    exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact434 fact441 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(FirstCountableTopology (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FirstCountableTopology unitInterval))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h840 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h839 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic51 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h840 fact433 fact436
  exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FrechetUrysohnSpace unitInterval))) fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(SequentialSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SequentialSpace unitInterval))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CountablyTightSpace unitInterval))) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h850 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h849 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h850 fact433
    exact h849
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h852 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h851 : TopologyByExample.RadialSpace unitInterval := propLogic4 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h852 fact456
    exact h851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : TopologyByExample.RadialSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.RadialSpace unitInterval))) fact455 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic17 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact434 fact441 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h860 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h857 : SeqCompactSpace unitInterval := propLogic11 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h860 fact456 fact462
    exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : SeqCompactSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace unitInterval))) fact460 fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic12 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact460 fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence unitInterval) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence unitInterval)))) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h869 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h868 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h869 fact433
    exact h868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h873 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h872 : CompletelyNormalSpace unitInterval := propLogic3 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h873 fact456
    exact h872
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic14 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat unitInterval) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.ContainsBetaNat unitInterval)))) fact468 fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact472 fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (PerfectlyNormalSpace unitInterval))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : CompletelyNormalSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompletelyNormalSpace unitInterval))) fact467 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval))) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(DiscreteTopology unitInterval) :=
  propLogic24 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact461 fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic16 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact479 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.ScatteredSpace unitInterval))) fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : PreconnectedSpace unitInterval :=
  propLogic3 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(Subsingleton unitInterval) :=
  propLogic0 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic21 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact488 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(IndiscreteTopology unitInterval) :=
  propLogic0 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic8 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact486 fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace unitInterval))) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic42 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact434 fact441 fact431 fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ExtremallyDisconnected unitInterval))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.FSpace unitInterval))) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h921 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h920 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic98 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h921 fact434 fact461 fact433 fact456
    exact h920
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact467 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.DyadicSpace unitInterval))) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h929 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h928 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic71 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h929 fact433 fact445
  exact h928
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.EberleinCompactSpace unitInterval))) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CorsonCompactSpace unitInterval))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(PreconnectedSpace (sp5)) :=
  have _h935 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h936 : Nonempty unitInterval := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((PreconnectedSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : CompactSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompactSpace (sp5)) ↔ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompactSpace unitInterval))) fact434 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : T2Space (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (T2Space (sp5)) ↔ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (T2Space unitInterval))) fact441 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(Finite (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp7)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(Countable (sp7)) :=
  propLogic1 (Countable (sp7)) (TopologicalSpace.SeparableSpace (sp7)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp7)) : TopologicalSpace.SeparableSpace (sp7))) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic95 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact258 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact264 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(FirstCountableTopology (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp7)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp7)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(SequentialSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SequentialSpace (sp7)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp7)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h966 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h965 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic4 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h966 fact519
    exact h965
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h968 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h967 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic4 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h968 fact292
    exact h967
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : TopologyByExample.RadialSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp7)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact520 fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : SeqCompactSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp7)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact297 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h977 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h976 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h977 fact519
    exact h976
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (sp7)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact526 fact527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp7)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp7)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h989 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h988 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h989 fact266
    exact h988
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic100 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)) : ((CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact531 fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : CompletelyNormalSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp7)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact525 fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp7)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ZeroDimensionalSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp7)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact327 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp7)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp7)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1003 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint TopologyByExample.OmegaOne
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))
    have h1002 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic101 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h1003 fact351 fact265 fact519 fact292
    exact h1002
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(PreconnectedSpace (sp7)) :=
  have _h1011 : Nonempty (ℕ → Bool) := inferInstance
  have _h1012 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp7)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : CompactSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp7)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact351 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : T2Space (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp7)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact309 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(SecondCountableTopology (sp4)) :=
  have _h1022 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(Finite (sp4)) :=
  propLogic1 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact555 fact552 fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact552 fact554 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(Countable (sp4)) :=
  have _h1042 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1043 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Countable (sp4)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable TopologyByExample.FortTwoToC.Space))) fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h1046 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1047 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h1050 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1051 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact555 fact552 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h1058 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1059 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h1062 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.SeparableSpace (sp4)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact555 fact552 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact555 fact552 fact567 fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h1069 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(FirstCountableTopology (sp4)) :=
  have _h1072 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((FirstCountableTopology (sp4)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic104 (TopologyByExample.CorsonCompactSpace (sp4)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace (sp4))) fact551 fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : FrechetUrysohnSpace (sp4) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : SequentialSpace (sp4) :=
  propLogic4 (FrechetUrysohnSpace (sp4)) (SequentialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp4)) : SequentialSpace (sp4))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic105 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp4))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp4))))) fact555 fact552 fact575 fact575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : TopologyByExample.RadialSpace (sp4) :=
  propLogic4 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : SeqCompactSpace (sp4) :=
  propLogic104 (SeqCompactSpace (sp4)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace (sp4))) fact567 fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic12 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact567 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h1095 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1096 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic106 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : T2Space (sp4) :=
  propLogic104 (T2Space (sp4)) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp4))) fact552 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp4)) (SeqCompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)) : ¬(SeqCompactSpace (sp4)))) fact582 fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact584 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h1107 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PerfectlyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic24 (CompactSpace TopologyByExample.FortTwoToC.Space) (DiscreteTopology TopologyByExample.FortTwoToC.Space) (Finite TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact555 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic107 _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)))) fact585 fact587 fact553 fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic33 (CompletelyNormalSpace (sp4)) (TopologyByExample.HereditarilyParacompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)) : CompletelyNormalSpace (sp4))) fact582 fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h1120 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1121 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic108 _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)))) fact591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic104 (TopologyByExample.ScatteredSpace (sp4)) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.ScatteredSpace (sp4))) fact566 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact595 fact552 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ZeroDimensionalSpace (sp4) :=
  propLogic104 (ZeroDimensionalSpace (sp4)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace (sp4))) fact596 fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact567 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact552 fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h1136 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((ExtremallyDisconnected (sp4)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact601 fact552 fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h1143 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1144 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic108 _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)))) fact602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h1148 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h1147 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h1148 fact575 fact562
  exact h1147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h1149 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1150 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic110 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact555 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h1155 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1156 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic104 (TopologyByExample.EberleinCompactSpace (sp4)) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.EberleinCompactSpace (sp4))) fact550 fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact596 fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(PreconnectedSpace (sp4)) :=
  have _h1165 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1166 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic102 _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PreconnectedSpace (sp4)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace TopologyByExample.FortTwoToC.Space))) fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : CompactSpace (sp4) :=
  propLogic104 (CompactSpace (sp4)) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp4))) fact555 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1176 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1175 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h1176 fact613
    exact h1175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h1179 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(SecondCountableTopology (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(Finite (sp0)) :=
  propLogic1 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)))) fact617 fact618 fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic113 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact617 fact618 fact636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic24 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)) : ParacompactSpace TopologyByExample.OpenLongRay)) fact638 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay)))) fact615 fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(FirstCountableTopology (sp0)) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : ¬(SequentialSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0)) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0)) → (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : TopologyByExample.RadialSpace (sp0) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact649 fact652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : SeqCompactSpace (sp0) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact655 fact656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic4 (FirstCountableTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace TopologyByExample.OpenLongRay)) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic20 (DiscreteTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact658 fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay)) fact615 fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic116 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1259 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1258 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h1259 fact613
    exact h1258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic100 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact665 fact614 fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact594 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space))) fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic117 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact668 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ((CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic112 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic16 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact680 fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact685 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact614 fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4 (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : T2Space (sp0) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact690 fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 (PreconnectedSpace TopologyByExample.OpenLongRay) (DiscreteTopology TopologyByExample.OpenLongRay) (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact685 fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (TotallySeparatedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)) : TotallyDisconnectedSpace TopologyByExample.OpenLongRay)) fact693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)) : ((TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace TopologyByExample.OpenLongRay)))) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic111 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic71 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact692 fact696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay))))) fact614 fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic22 (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)))) fact698 fact690 fact663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic119 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1322 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h1321 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h1322 fact677
  exact h1321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) fact703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic114 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic61 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact708 fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : PreconnectedSpace (sp0) :=
  propLogic120 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact709 fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h1347 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : CompactSpace (sp0) :=
  propLogic120 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact617 fact618 fact713 fact714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogic1 (SecondCountableTopology TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic1 (Finite TopologyByExample.LexicographicSquare) (SecondCountableTopology TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)) : SecondCountableTopology TopologyByExample.LexicographicSquare)) fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic1 (Countable TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1362 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h1361 : CompactSpace TopologyByExample.LexicographicSquare := propLogic3 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h1362 fact723
    exact h1361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1365 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h1364 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1365 fact723
    exact h1364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1366 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h1363 : T2Space TopologyByExample.LexicographicSquare := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h1366 fact725
    exact h1363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic7 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact724 fact726 fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) fact724 fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1383 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h1380 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h1383 fact725 fact735
    exact h1380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic3 (T1Space TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)) : T1Space TopologyByExample.LexicographicSquare)) fact726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic1 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare)) fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (T1Space TopologyByExample.LexicographicSquare) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare)) fact737 fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic14 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)) : SigmaCompactSpace TopologyByExample.LexicographicSquare)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic3 (LindelofSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)) : LindelofSpace TopologyByExample.LexicographicSquare)) fact742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (LindelofSpace TopologyByExample.LexicographicSquare) (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)) : HereditarilyLindelofSpace TopologyByExample.LexicographicSquare)) fact743 fact744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1401 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h1400 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1401 fact724 fact725 fact730
    exact h1400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1403 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h1402 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1403 fact725
    exact h1402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)) : ParacompactSpace TopologyByExample.LexicographicSquare)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic70 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact751 fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact750 fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic41 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) fact749 fact726 fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic24 (PreconnectedSpace TopologyByExample.LexicographicSquare) (ExtremallyDisconnected TopologyByExample.LexicographicSquare) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)) : PreirreducibleSpace TopologyByExample.LexicographicSquare)) fact751 fact756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic42 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (TopologyByExample.FSpace TopologyByExample.LexicographicSquare) (Finite TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) fact724 fact726 fact719 fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h1422 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h1421 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic121 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h1422 fact751 fact725 fact717
  exact h1421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : ¬(Countable Circle) :=
  propLogic24 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact762 fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : T2Space Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : FirstCountableTopology Circle :=
  propLogic3 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact765 fact767 fact768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : CountablyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : SecondCountableTopology Circle :=
  propLogic34 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact770 fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : TopologicalSpace.SeparableSpace Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : TopologyByExample.DyadicSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact765 fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace Circle) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (Circle)) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : FrechetUrysohnSpace Circle :=
  propLogic4 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : SequentialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic3 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact779
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : TopologyByExample.RadialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : SeqCompactSpace Circle :=
  propLogic11 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact778 fact770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic52 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact775 fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : PerfectlyNormalSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : CompletelyNormalSpace Circle :=
  propLogic3 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic14 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(DiscreteTopology Circle) :=
  propLogic24 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact765 fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic16 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact788 fact789
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic58 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact765 fact767 fact766 fact791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : PreconnectedSpace Circle :=
  propLogic3 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : ¬(PreirreducibleSpace Circle) :=
  propLogic21 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact767 fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : ¬(ExtremallyDisconnected Circle) :=
  propLogic24 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact794 fact795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : RegularSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : CompletelyRegularSpace Circle :=
  propLogic9 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact797 fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic22 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact799 fact767 fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact765 fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact801
-- 0001000000001100000000000000: product(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact4, fact8, fact9, fact12, fact17, fact18, fact19, fact20, fact27, fact29, fact30, fact26, fact37, fact39, fact41, fact46, fact48, fact53, fact57, fact59, fact63, fact66, fact70, fact71, fact74, fact77, fact78, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (12296 : Nat).testBit i.val) :=
  Core.mk_realises 12296 (dec_false fact4) (dec_false fact8) (dec_false fact9) (dec_true fact12) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact26) (dec_true fact37) (dec_true fact39) (dec_false fact41) (dec_false fact46) (dec_false fact48) (dec_false fact53) (dec_false fact57) (dec_false fact59) (dec_false fact63) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact74) (dec_false fact77) (dec_false fact78) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact81, fact40⟩, realises1⟩
-- 0000000001101100000000000000: sum(compact-supercontinuum-star, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact85, fact95, fact96, fact97, fact100, fact94, fact102, fact103, fact105, fact108, fact111, fact113, fact120, fact125, fact131, fact133, fact136, fact137, fact139, fact145, fact146, fact150, fact152, fact154, fact156, fact162, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13824 : Nat).testBit i.val) :=
  Core.mk_realises 13824 (dec_false fact85) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact94) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_true fact108) (dec_true fact111) (dec_false fact113) (dec_true fact120) (dec_true fact125) (dec_false fact131) (dec_false fact133) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact145) (dec_false fact146) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact162) (dec_false fact164) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact166, fact167⟩, realises4⟩
-- 0001001000000110000000000000: sum(measure-algebra-stone-space, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact174, fact177, fact185, fact189, fact192, fact176, fact196, fact201, fact202, fact204, fact206, fact209, fact210, fact215, fact216, fact219, fact221, fact222, fact224, fact228, fact231, fact234, fact239, fact240, fact241, fact243, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (24648 : Nat).testBit i.val) :=
  Core.mk_realises 24648 (dec_false fact174) (dec_false fact177) (dec_false fact185) (dec_true fact189) (dec_false fact192) (dec_false fact176) (dec_true fact196) (dec_false fact201) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_true fact215) (dec_true fact216) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact228) (dec_false fact231) (dec_false fact234) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact247, fact248⟩, realises19⟩
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact254, fact256, fact260, fact271, fact275, fact277, fact279, fact286, fact301, fact303, fact304, fact300, fact307, fact308, fact311, fact312, fact315, fact320, fact323, fact325, fact332, fact335, fact339, fact340, fact342, fact346, fact347, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact254) (dec_false fact256) (dec_true fact260) (dec_true fact271) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_false fact286) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact300) (dec_true fact307) (dec_true fact308) (dec_false fact311) (dec_false fact312) (dec_false fact315) (dec_false fact320) (dec_false fact323) (dec_false fact325) (dec_true fact332) (dec_false fact335) (dec_false fact339) (dec_false fact340) (dec_false fact342) (dec_false fact346) (dec_false fact347) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact352, fact310⟩, realises30⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact353, fact358, fact362, fact368, fact372, fact375, fact378, fact380, fact383, fact386, fact393, fact394, fact357, fact395, fact396, fact397, fact399, fact400, fact402, fact403, fact407, fact408, fact409, fact411, fact415, fact417, fact419, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact353) (dec_false fact358) (dec_false fact362) (dec_true fact368) (dec_false fact372) (dec_true fact375) (dec_true fact378) (dec_false fact380) (dec_false fact383) (dec_false fact386) (dec_false fact393) (dec_false fact394) (dec_false fact357) (dec_true fact395) (dec_true fact396) (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact402) (dec_false fact403) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_false fact415) (dec_false fact417) (dec_false fact419) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact355, fact428⟩, realises49⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact432, fact440, fact443, fact444, fact446, fact439, fact447, fact448, fact452, fact453, fact454, fact458, fact464, fact466, fact471, fact474, fact475, fact476, fact478, fact483, fact493, fact496, fact497, fact498, fact500, fact503, fact504, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact432) (dec_false fact440) (dec_false fact443) (dec_false fact444) (dec_false fact446) (dec_false fact439) (dec_false fact447) (dec_false fact448) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact458) (dec_true fact464) (dec_true fact466) (dec_false fact471) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact478) (dec_false fact483) (dec_false fact493) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact500) (dec_false fact503) (dec_false fact504) (dec_false fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact506, fact507⟩, realises74⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact508, fact510, fact511, fact512, fact513, fact509, fact514, fact515, fact516, fact517, fact518, fact522, fact523, fact524, fact528, fact529, fact530, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact508) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_false fact513) (dec_false fact509) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact522) (dec_true fact523) (dec_true fact524) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact544, fact545⟩, realises81⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact549, fact559, fact560, fact561, fact564, fact565, fact569, fact570, fact572, fact573, fact576, fact577, fact578, fact581, fact583, fact586, fact590, fact589, fact592, fact593, fact597, fact600, fact603, fact605, fact607, fact608, fact571, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact549) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact564) (dec_false fact565) (dec_false fact569) (dec_false fact570) (dec_true fact572) (dec_true fact573) (dec_true fact576) (dec_true fact577) (dec_true fact578) (dec_true fact581) (dec_false fact583) (dec_false fact586) (dec_false fact590) (dec_false fact589) (dec_false fact592) (dec_true fact593) (dec_true fact597) (dec_false fact600) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact608) (dec_true fact571) (dec_false fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact612, fact582⟩, realises110⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact624, fact627, fact629, fact631, fact635, fact626, fact637, fact642, fact645, fact646, fact648, fact653, fact657, fact664, fact672, fact673, fact675, fact677, fact679, fact683, fact689, fact697, fact700, fact701, fact702, fact705, fact706, fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact624) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact635) (dec_false fact626) (dec_false fact637) (dec_false fact642) (dec_false fact645) (dec_false fact646) (dec_false fact648) (dec_true fact653) (dec_true fact657) (dec_true fact664) (dec_false fact672) (dec_false fact673) (dec_false fact675) (dec_false fact677) (dec_false fact679) (dec_false fact683) (dec_false fact689) (dec_false fact697) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact705) (dec_false fact706) (dec_true fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact715, fact692⟩, realises125⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact719, fact720, fact722, fact727, fact729, fact717, fact716, fact730, fact731, fact732, fact733, fact734, fact736, fact740, fact741, fact745, fact746, fact747, fact748, fact755, fact754, fact757, fact758, fact725, fact728, fact760, fact759, fact751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact719) (dec_false fact720) (dec_true fact722) (dec_true fact727) (dec_false fact729) (dec_false fact717) (dec_false fact716) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_true fact736) (dec_true fact740) (dec_false fact741) (dec_false fact745) (dec_true fact746) (dec_true fact747) (dec_false fact748) (dec_false fact755) (dec_false fact754) (dec_false fact757) (dec_false fact758) (dec_true fact725) (dec_false fact728) (dec_false fact760) (dec_false fact759) (dec_true fact751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨fact724, fact726⟩, realises150⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨fact761, fact764, fact769, fact773, fact766, fact774, fact776, fact768, fact777, fact778, fact780, fact781, fact782, fact783, fact786, fact784, fact787, fact785, fact779, fact790, fact792, fact796, fact800, fact791, fact775, fact801, fact802, fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false fact761) (dec_false fact764) (dec_true fact769) (dec_true fact773) (dec_true fact766) (dec_true fact774) (dec_true fact776) (dec_true fact768) (dec_true fact777) (dec_true fact778) (dec_true fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact786) (dec_true fact784) (dec_true fact787) (dec_true fact785) (dec_true fact779) (dec_false fact790) (dec_false fact792) (dec_false fact796) (dec_false fact800) (dec_false fact791) (dec_true fact775) (dec_true fact801) (dec_true fact802) (dec_true fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨fact765, fact767⟩, realises160⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
