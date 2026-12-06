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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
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
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h7 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h6 : T2Space TopologyByExample.OpenLongRay := propLogic12 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h7 fact0
    exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic61 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h10 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic0 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic39 _ ((«conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(SecondCountableTopology (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Finite (sp0)) :=
  propLogic1 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic12 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact17 fact18 fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic37 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)))) fact4 fact5 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic37 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact4 fact5 fact29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(FirstCountableTopology (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(SequentialSpace (sp0)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (sp0)) (SequentialSpace (sp0)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp0)) : TopologyByExample.CountablyTightSpace (sp0))) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic38 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic12 (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic12 (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : TopologyByExample.RadialSpace (sp0) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact39 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic54 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact17 fact18 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic38 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : SeqCompactSpace (sp0) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact45 fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic12 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)) : LocallyPathConnectedSpace TopologyByExample.OpenLongRay)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic56 (DiscreteTopology TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact51 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay)))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay))) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic67 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay))) fact3 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h100 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h99 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h100 fact0
    exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic44 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact59 fact1 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic29 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact63 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic45 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic37 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact62 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic7 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact17 fact18 fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact72 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic34 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ((CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic53 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact50 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact83 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact1 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic12 (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : T2Space (sp0) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact88 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (PreconnectedSpace TopologyByExample.OpenLongRay) (DiscreteTopology TopologyByExample.OpenLongRay) (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact83 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (TotallySeparatedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)) : TotallyDisconnectedSpace TopologyByExample.OpenLongRay)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)) : ((TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace TopologyByExample.OpenLongRay)))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic25 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact90 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic39 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (Finite (OnePoint TopologyByExample.OpenLongRay)) (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) : SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic70 (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) (Finite (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint TopologyByExample.OpenLongRay)) (h4 := h4) : TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) fact96 fact88 fact97 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h171 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h170 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h171 fact76
  exact h170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic72 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact107 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic39 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : PreconnectedSpace (sp0) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact108 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h194 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic12 (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : CompactSpace (sp0) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact4 fact5 fact96 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(Finite (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Finite (sp2)) ↔ (Finite TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (Finite unitInterval))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h208 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h207 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic74 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h208 fact119 fact118 fact120
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h209 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h206 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic75 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h209 fact118 fact121
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.SeparableSpace unitInterval))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(Countable (sp2)) :=
  propLogic1 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h216 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h215 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic12 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h216 fact118
    exact h215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact119 fact126 fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(FirstCountableTopology (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FirstCountableTopology unitInterval))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h233 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h232 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic75 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h233 fact118 fact121
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FrechetUrysohnSpace unitInterval))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CountablyTightSpace unitInterval))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(SequentialSpace (sp2)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (sp2)) (SequentialSpace (sp2)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp2)) : TopologyByExample.CountablyTightSpace (sp2))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h243 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h242 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic12 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h243 fact118
    exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h245 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h244 : TopologyByExample.RadialSpace unitInterval := propLogic12 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h245 fact141
    exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : TopologyByExample.RadialSpace (sp2) :=
  propLogic49 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.RadialSpace unitInterval))) fact140 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic54 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact119 fact126 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : CountablyCompactSpace unitInterval :=
  propLogic12 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h253 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h250 : SeqCompactSpace unitInterval := propLogic30 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h253 fact141 fact147
    exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : SeqCompactSpace (sp2) :=
  propLogic49 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace unitInterval))) fact145 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic10 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact145 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence unitInterval) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence unitInterval)))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h262 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h261 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h262 fact118
    exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic45 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h266 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h265 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h266 fact141
    exact h265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic45 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic52 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat unitInterval) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.ContainsBetaNat unitInterval)))) fact153 fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic12 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact157 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (PerfectlyNormalSpace unitInterval))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : CompletelyNormalSpace (sp2) :=
  propLogic49 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompletelyNormalSpace unitInterval))) fact152 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(DiscreteTopology unitInterval) :=
  propLogic16 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact146 fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic53 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact164 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic59 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.ScatteredSpace unitInterval))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic12 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : PreconnectedSpace unitInterval :=
  propLogic0 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : T2Space unitInterval :=
  propLogic12 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(Subsingleton unitInterval) :=
  propLogic3 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic28 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact173 fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(IndiscreteTopology unitInterval) :=
  propLogic3 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic6 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact171 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic59 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace unitInterval))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic70 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact119 fact126 fact116 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ExtremallyDisconnected unitInterval))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.FSpace unitInterval))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h314 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h313 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic76 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h314 fact119 fact146 fact118 fact141
    exact h313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic16 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact152 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.DyadicSpace unitInterval))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.EberleinCompactSpace unitInterval))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic47 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CorsonCompactSpace unitInterval))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(PreconnectedSpace (sp2)) :=
  have _h328 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h329 : Nonempty unitInterval := inferInstance
  propLogic46 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : CompactSpace (sp2) :=
  propLogic49 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompactSpace unitInterval))) fact119 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : T2Space (sp2) :=
  propLogic49 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (T2Space unitInterval))) fact126 fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(SecondCountableTopology (sp1)) :=
  have _h339 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(Finite (sp1)) :=
  propLogic1 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) :=
  propLogic3 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic3 (Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(Countable (sp1)) :=
  have _h347 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h348 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Countable (sp1)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable TopologyByExample.FortTwoToC.Space))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h351 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h352 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  have _h355 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h356 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic3 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h361 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h362 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (CompactSpace TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic29 (RegularSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)) : RegularSpace TopologyByExample.FortTwoToC.Space)) fact18 fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic16 (RegularSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact204 fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h371 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact46 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h376 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(FirstCountableTopology (sp1)) :=
  have _h379 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic79 (TopologyByExample.CorsonCompactSpace (sp1)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace (sp1))) fact16 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : FrechetUrysohnSpace (sp1) :=
  propLogic12 (TopologyByExample.CorsonCompactSpace (sp1)) (FrechetUrysohnSpace (sp1)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp1)) : FrechetUrysohnSpace (sp1))) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : SequentialSpace (sp1) :=
  propLogic12 (FrechetUrysohnSpace (sp1)) (SequentialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)) : SequentialSpace (sp1))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic80 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp1))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp1))))) fact17 fact18 fact215 fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.RadialSpace (sp1) :=
  propLogic12 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : SeqCompactSpace (sp1) :=
  propLogic79 (SeqCompactSpace (sp1)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace (sp1))) fact47 fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic10 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact47 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h404 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h405 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : T2Space (sp1) :=
  propLogic79 (T2Space (sp1)) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp1))) fact18 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic82 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact222 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h412 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic16 (CompactSpace TopologyByExample.FortTwoToC.Space) (DiscreteTopology TopologyByExample.FortTwoToC.Space) (Finite TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact17 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic83 _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)))) fact74 fact225 fact213 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic22 (CompletelyNormalSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)) : CompletelyNormalSpace (sp1))) fact222 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h425 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h426 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic84 _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)))) fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic79 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.ScatteredSpace (sp1))) fact46 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic85 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact232 fact18 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ZeroDimensionalSpace (sp1) :=
  propLogic79 (ZeroDimensionalSpace (sp1)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace (sp1))) fact233 fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic56 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact47 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact18 fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h441 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic34 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic57 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact238 fact18 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h448 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h449 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic84 _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)))) fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h453 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h452 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic86 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h453 fact215 fact73
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h454 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h455 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact17 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic16 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) fact64 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h460 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h461 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : TopologyByExample.EberleinCompactSpace (sp1) :=
  propLogic79 (TopologyByExample.EberleinCompactSpace (sp1)) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.EberleinCompactSpace (sp1))) fact15 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact233 fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(PreconnectedSpace (sp1)) :=
  have _h470 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h471 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic77 _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PreconnectedSpace (sp1)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace TopologyByExample.FortTwoToC.Space))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : CompactSpace (sp1) :=
  propLogic79 (CompactSpace (sp1)) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp1))) fact17 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(Finite (sp5)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Finite (sp5)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (Ultrafilter ℕ)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : Finite Bool :=
  have h484 : Finite Bool := inferInstance
  let : Finite Bool := h484
  (by
    let X := Bool
    let h_finite := h484
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : CompactSpace Bool :=
  propLogic0 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : CompactSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : CompactSpace (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompactSpace (sp5)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (Ultrafilter ℕ)))) fact255 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(SeqCompactSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (Ultrafilter ℕ)))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(Countable (sp5)) :=
  propLogic91 (CompactSpace (sp5)) (Countable (sp5)) (SeqCompactSpace (sp5)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp5)) : SeqCompactSpace (sp5))) fact257 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic27 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact261 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : SecondCountableTopology Bool :=
  propLogic12 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic12 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic12 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic12 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : RegularSpace (Ultrafilter ℕ) :=
  propLogic29 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact269 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic30 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact268 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)))) fact267 fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic3 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : TopologicalSpace.SeparableSpace Bool :=
  propLogic12 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)))) fact279 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic89 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact281 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic7 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (CompactSpace (Ultrafilter ℕ)) (FirstCountableTopology (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) fact256 fact269 fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(FirstCountableTopology (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (Ultrafilter ℕ)))) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic18 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact256 fact269 fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic1 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (Ultrafilter ℕ)))) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic12 (CompactSpace (ℕ → Bool)) (CountablyCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)) : CountablyCompactSpace (ℕ → Bool))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic12 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : CountablyCompactSpace (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CountablyCompactSpace (sp5)) ↔ (CountablyCompactSpace (ℕ → Bool)) ∧ (CountablyCompactSpace (Ultrafilter ℕ)))) fact289 fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(SequentialSpace (sp5)) :=
  propLogic16 (CountablyCompactSpace (sp5)) (SequentialSpace (sp5)) (SeqCompactSpace (sp5)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (sp5)) : SeqCompactSpace (sp5))) fact291 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic12 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic3 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic3 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic14 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact294 fact256 fact269 fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic17 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (Ultrafilter ℕ)))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : Countable Bool :=
  propLogic0 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : SeqCompactSpace Bool :=
  propLogic31 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact254 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : SeqCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic10 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact303 fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic92 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (Ultrafilter ℕ)))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic22 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact269 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (Ultrafilter ℕ)))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)))) fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(Subsingleton Bool) :=
  have h586 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h586
  (by
    let X := Bool
    let h_nontrivial := h586
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ZeroDimensionalSpace Bool :=
  propLogic12 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic31 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact293 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic32 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact269 fact320 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ZeroDimensionalSpace (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)))) fact318 fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic12 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : T2Space Bool :=
  propLogic12 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : T2Space (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic56 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact303 fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic28 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact325 fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : CompletelyRegularSpace Bool :=
  propLogic0 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic57 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact330 fact325 fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h624 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h623 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) h624 fact274
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic95 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)))) fact255 fact256 fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic8 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact293 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic21 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic33 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact296 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (Ultrafilter ℕ)))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic16 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact282 fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic28 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact268 fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.ScatteredSpace Bool :=
  propLogic12 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Bool)) : TopologyByExample.ScatteredSpace Bool)) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : T0Space Bool :=
  propLogic12 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (Bool)) : T0Space Bool)) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TotallySeparatedSpace Bool :=
  propLogic60 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)) : TotallySeparatedSpace Bool)) fact317 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TotallyDisconnectedSpace Bool :=
  propLogic0 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)) : TotallyDisconnectedSpace Bool)) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (Bool)) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : TotallyDisconnectedSpace (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TotallyDisconnectedSpace (sp5)) ↔ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (Ultrafilter ℕ)))) fact347 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(DiscreteTopology (sp5)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (DiscreteTopology (sp5)) ↔ (DiscreteTopology (ℕ → Bool)) ∧ (DiscreteTopology (Ultrafilter ℕ)))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(PreconnectedSpace (sp5)) :=
  propLogic28 (PreconnectedSpace (sp5)) (DiscreteTopology (sp5)) (TotallyDisconnectedSpace (sp5)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)) : DiscreteTopology (sp5))) fact348 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : T2Space (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (T2Space (sp5)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (Ultrafilter ℕ)))) fact325 fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)) : ((SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (SecondCountableTopology TopologyByExample.OmegaOne)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(SecondCountableTopology (sp3)) :=
  have _h670 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(Finite (sp3)) :=
  propLogic1 (Finite (sp3)) (SecondCountableTopology (sp3)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp3)) : SecondCountableTopology (sp3))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(Countable (sp3)) :=
  have _h674 : Nonempty (ℕ → Bool) := inferInstance
  have _h675 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic88 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Countable (sp3)) ↔ (Countable (ℕ → Bool)) ∧ (Countable (OnePoint TopologyByExample.OmegaOne)))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic96 (Cardinal.mk (sp3) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp3) ≤ Cardinal.continuum)) fact361 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic39 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h687 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h686 : T2Space TopologyByExample.OmegaOne := propLogic12 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h687 fact365
    exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact366 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic41 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne))) fact364 fact368 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic96 (TopologyByExample.WeightAtMostContinuum (sp3)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.WeightAtMostContinuum (sp3))) fact267 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h696 : Nonempty (ℕ → Bool) := inferInstance
  have _h697 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic90 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne))) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h702 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologicalSpace.SeparableSpace (sp3)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h707 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic61 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic1 (Countable TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)) : (Countable (OnePoint TopologyByExample.OmegaOne)) ↔ (Countable TopologyByExample.OmegaOne))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic97 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (Countable (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (OnePoint TopologyByExample.OmegaOne)) : Countable (OnePoint TopologyByExample.OmegaOne))) fact364 fact368 fact380 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(FirstCountableTopology (sp3)) :=
  have _h718 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((FirstCountableTopology (sp3)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : T1Space Bool :=
  propLogic0 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : T1Space (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h728 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h727 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic12 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h728 fact387
    exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic75 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact388 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic98 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.RadialSpace (sp3)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((T1Space (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.RadialSpace (sp3)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact386 fact391 fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic1 (FrechetUrysohnSpace (sp3)) (TopologyByExample.RadialSpace (sp3)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)) : TopologyByExample.RadialSpace (sp3))) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h736 : Nonempty (ℕ → Bool) := inferInstance
  have _h737 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.CountablyTightSpace (sp3)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp3)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(SequentialSpace (sp3)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (sp3)) (SequentialSpace (sp3)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp3)) : TopologyByExample.CountablyTightSpace (sp3))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : SeqCompactSpace (sp3) :=
  propLogic96 (SeqCompactSpace (sp3)) (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : SeqCompactSpace (sp3))) fact303 fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h745 : Nonempty (ℕ → Bool) := inferInstance
  have _h746 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : T2Space (sp3) :=
  propLogic96 (T2Space (sp3)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : T2Space (sp3))) fact325 fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic82 (TopologyByExample.ContainsBetaNat (sp3)) (SeqCompactSpace (sp3)) (T2Space (sp3)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)) : ¬(SeqCompactSpace (sp3)))) fact400 fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h753 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (sp3)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic56 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact404 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h762 : Nonempty (ℕ → Bool) := inferInstance
  have _h763 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp3)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : FirstCountableTopology Bool :=
  propLogic0 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : FirstCountableTopology (ℕ → Bool) :=
  propLogic38 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (CompletelyNormalSpace (sp3)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology (OnePoint TopologyByExample.OmegaOne))) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp3)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∨ (DiscreteTopology (ℕ → Bool))))) fact372 fact386 fact410 fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h774 : Nonempty (ℕ → Bool) := inferInstance
  have _h775 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp3)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h778 : Nonempty (ℕ → Bool) := inferInstance
  have _h779 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic88 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic31 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact379 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic32 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact366 fact416 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic101 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact417 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ZeroDimensionalSpace (sp3) :=
  propLogic96 (ZeroDimensionalSpace (sp3)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ZeroDimensionalSpace (sp3))) fact318 fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h792 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic34 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (sp3)) → (ExtremallyDisconnected (ℕ → Bool))))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h795 : Nonempty (ℕ → Bool) := inferInstance
  have _h796 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic102 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp3)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h799 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h798 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) h799 fact411
  exact h798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)) : ∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h803 : Nonempty (ℕ → Bool) := inferInstance
  have _h804 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic90 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h811 : Nonempty (ℕ → Bool) := inferInstance
  have _h812 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic90 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h815 : Nonempty (ℕ → Bool) := inferInstance
  have _h816 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic90 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(PreconnectedSpace Bool) :=
  propLogic78 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact316 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic37 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(PreconnectedSpace (sp3)) :=
  have _h823 : Nonempty (ℕ → Bool) := inferInstance
  have _h824 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic88 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PreconnectedSpace (sp3)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OmegaOne)))) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : CompactSpace (sp3) :=
  propLogic96 (CompactSpace (sp3)) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : CompactSpace (sp3))) fact255 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(Finite (sp4)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp4)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(Countable (sp4)) :=
  propLogic1 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic89 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact361 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact267 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(FirstCountableTopology (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(SequentialSpace (sp4)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (sp4)) (SequentialSpace (sp4)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp4)) : TopologyByExample.CountablyTightSpace (sp4))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h852 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h851 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic12 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h852 fact444
    exact h851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : TopologyByExample.RadialSpace (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact445 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : SeqCompactSpace (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact303 fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic92 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h861 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h860 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h861 fact444
    exact h860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic45 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact450 fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h873 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h872 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h873 fact365
    exact h872
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic44 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)) : ((CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact455 fact366 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : CompletelyNormalSpace (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact449 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ZeroDimensionalSpace (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact318 fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic88 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h887 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint TopologyByExample.OmegaOne
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))
    have h886 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic104 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h887 fact255 fact364 fact444 fact387
    exact h886
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic90 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(PreconnectedSpace (sp4)) :=
  have _h895 : Nonempty (ℕ → Bool) := inferInstance
  have _h896 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic46 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : CompactSpace (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp4)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact255 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : T2Space (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp4)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact325 fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogic1 (SecondCountableTopology TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic1 (Finite TopologyByExample.LexicographicSquare) (SecondCountableTopology TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)) : SecondCountableTopology TopologyByExample.LexicographicSquare)) fact472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic1 (Countable TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h914 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h913 : CompactSpace TopologyByExample.LexicographicSquare := propLogic0 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h914 fact477
    exact h913
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h917 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h916 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic12 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h917 fact477
    exact h916
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h918 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h915 : T2Space TopologyByExample.LexicographicSquare := propLogic12 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h918 fact479
    exact h915
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic41 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact478 fact480 fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic6 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) fact478 fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h935 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h932 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h935 fact479 fact489
    exact h932
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic0 (T1Space TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)) : T1Space TopologyByExample.LexicographicSquare)) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic1 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare)) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic67 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (T1Space TopologyByExample.LexicographicSquare) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare)) fact491 fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic45 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (CompactSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)) : SigmaCompactSpace TopologyByExample.LexicographicSquare)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic0 (LindelofSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)) : LindelofSpace TopologyByExample.LexicographicSquare)) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic53 (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (LindelofSpace TopologyByExample.LexicographicSquare) (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)) : HereditarilyLindelofSpace TopologyByExample.LexicographicSquare)) fact497 fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h953 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h952 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic54 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h953 fact478 fact479 fact484
    exact h952
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h955 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h954 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h955 fact479
    exact h954
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic12 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)) : ParacompactSpace TopologyByExample.LexicographicSquare)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic91 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact505 fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic6 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact504 fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic23 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) fact503 fact480 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic16 (PreconnectedSpace TopologyByExample.LexicographicSquare) (ExtremallyDisconnected TopologyByExample.LexicographicSquare) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)) : PreirreducibleSpace TopologyByExample.LexicographicSquare)) fact505 fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic70 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (TopologyByExample.FSpace TopologyByExample.LexicographicSquare) (Finite TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) fact478 fact480 fact473 fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h974 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h973 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic105 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h974 fact505 fact479 fact471
  exact h973
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(Subsingleton Circle) :=
  propLogic3 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(Countable Circle) :=
  propLogic16 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact516 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : T2Space Circle :=
  propLogic12 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : FirstCountableTopology Circle :=
  propLogic0 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic48 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact519 fact521 fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : CountablyCompactSpace Circle :=
  propLogic12 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic12 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : SecondCountableTopology Circle :=
  propLogic8 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact524 fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic12 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : TopologicalSpace.SeparableSpace Circle :=
  propLogic12 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : TopologyByExample.DyadicSpace Circle :=
  propLogic8 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact519 fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace Circle) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (Circle)) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : FrechetUrysohnSpace Circle :=
  propLogic12 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : SequentialSpace Circle :=
  propLogic12 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : TopologyByExample.RadialSpace Circle :=
  propLogic12 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact532 fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic106 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact529 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : PerfectlyNormalSpace Circle :=
  propLogic12 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : CompletelyNormalSpace Circle :=
  propLogic0 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic45 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic0 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(DiscreteTopology Circle) :=
  propLogic16 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact519 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic53 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact542 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic12 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : PreconnectedSpace Circle :=
  propLogic0 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(PreirreducibleSpace Circle) :=
  propLogic28 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact521 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(IndiscreteTopology Circle) :=
  propLogic3 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic6 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact546 fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(ExtremallyDisconnected Circle) :=
  propLogic16 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact546 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : RegularSpace Circle :=
  propLogic12 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : WeaklyLocallyCompactSpace Circle :=
  propLogic12 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : CompletelyRegularSpace Circle :=
  propLogic29 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact551 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic57 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact553 fact521 fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic8 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact519 fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic0 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact556
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact11, fact14, fact22, fact24, fact28, fact13, fact30, fact34, fact35, fact38, fact37, fact43, fact49, fact58, fact67, fact68, fact71, fact76, fact78, fact81, fact87, fact95, fact99, fact100, fact101, fact104, fact105, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact11) (dec_false fact14) (dec_false fact22) (dec_false fact24) (dec_false fact28) (dec_false fact13) (dec_false fact30) (dec_false fact34) (dec_false fact35) (dec_false fact38) (dec_false fact37) (dec_true fact43) (dec_true fact49) (dec_true fact58) (dec_false fact67) (dec_false fact68) (dec_false fact71) (dec_false fact76) (dec_false fact78) (dec_false fact81) (dec_false fact87) (dec_false fact95) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact104) (dec_false fact105) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact113, fact90⟩, realises15⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact117, fact125, fact128, fact129, fact131, fact124, fact132, fact133, fact137, fact139, fact138, fact143, fact149, fact151, fact156, fact159, fact160, fact161, fact163, fact168, fact178, fact181, fact182, fact183, fact185, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact117) (dec_false fact125) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact124) (dec_false fact132) (dec_false fact133) (dec_false fact137) (dec_false fact139) (dec_false fact138) (dec_true fact143) (dec_true fact149) (dec_true fact151) (dec_false fact156) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact163) (dec_false fact168) (dec_false fact178) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact185) (dec_false fact188) (dec_false fact189) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact191, fact192⟩, realises20⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact195, fact198, fact199, fact200, fact202, fact206, fact208, fact209, fact211, fact212, fact216, fact217, fact218, fact221, fact223, fact224, fact228, fact227, fact230, fact231, fact234, fact237, fact240, fact242, fact244, fact245, fact210, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact195) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact202) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_true fact211) (dec_true fact212) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact221) (dec_false fact223) (dec_false fact224) (dec_false fact228) (dec_false fact227) (dec_false fact230) (dec_true fact231) (dec_true fact234) (dec_false fact237) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_true fact245) (dec_true fact210) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact249, fact222⟩, realises34⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact252, fact260, fact264, fact273, fact277, fact280, fact283, fact285, fact288, fact292, fact299, fact300, fact259, fact305, fact306, fact307, fact309, fact310, fact312, fact315, fact322, fact328, fact332, fact334, fact338, fact340, fact342, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact252) (dec_false fact260) (dec_false fact264) (dec_true fact273) (dec_false fact277) (dec_true fact280) (dec_true fact283) (dec_false fact285) (dec_false fact288) (dec_false fact292) (dec_false fact299) (dec_false fact300) (dec_false fact259) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact315) (dec_true fact322) (dec_false fact328) (dec_false fact332) (dec_false fact334) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact257, fact352⟩, realises62⟩
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact358, fact359, fact363, fact370, fact374, fact376, fact378, fact384, fact393, fact395, fact394, fact392, fact398, fact399, fact401, fact402, fact408, fact411, fact413, fact414, fact419, fact420, fact421, fact422, fact424, fact427, fact428, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact358) (dec_false fact359) (dec_true fact363) (dec_true fact370) (dec_false fact374) (dec_false fact376) (dec_false fact378) (dec_false fact384) (dec_false fact393) (dec_false fact395) (dec_false fact394) (dec_false fact392) (dec_true fact398) (dec_true fact399) (dec_false fact401) (dec_false fact402) (dec_false fact408) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact424) (dec_false fact427) (dec_false fact428) (dec_false fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact432, fact400⟩, realises65⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact433, fact435, fact436, fact437, fact438, fact434, fact439, fact440, fact441, fact443, fact442, fact446, fact447, fact448, fact452, fact453, fact454, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact433) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438) (dec_false fact434) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact443) (dec_false fact442) (dec_true fact446) (dec_true fact447) (dec_true fact448) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact468, fact469⟩, realises76⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact473, fact474, fact476, fact481, fact483, fact471, fact470, fact484, fact485, fact486, fact487, fact488, fact490, fact494, fact495, fact499, fact500, fact501, fact502, fact509, fact508, fact511, fact512, fact479, fact482, fact514, fact513, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact473) (dec_false fact474) (dec_true fact476) (dec_true fact481) (dec_false fact483) (dec_false fact471) (dec_false fact470) (dec_true fact484) (dec_true fact485) (dec_true fact486) (dec_true fact487) (dec_true fact488) (dec_true fact490) (dec_true fact494) (dec_false fact495) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_false fact509) (dec_false fact508) (dec_false fact511) (dec_false fact512) (dec_true fact479) (dec_false fact482) (dec_false fact514) (dec_false fact513) (dec_true fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨fact478, fact480⟩, realises106⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨fact515, fact518, fact523, fact527, fact520, fact528, fact530, fact522, fact531, fact532, fact534, fact535, fact536, fact537, fact540, fact538, fact541, fact539, fact533, fact544, fact549, fact550, fact554, fact555, fact529, fact556, fact557, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false fact515) (dec_false fact518) (dec_true fact523) (dec_true fact527) (dec_true fact520) (dec_true fact528) (dec_true fact530) (dec_true fact522) (dec_true fact531) (dec_true fact532) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_false fact540) (dec_true fact538) (dec_true fact541) (dec_true fact539) (dec_true fact533) (dec_false fact544) (dec_false fact549) (dec_false fact550) (dec_false fact554) (dec_false fact555) (dec_true fact529) (dec_true fact556) (dec_true fact557) (dec_true fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨fact519, fact521⟩, realises116⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
