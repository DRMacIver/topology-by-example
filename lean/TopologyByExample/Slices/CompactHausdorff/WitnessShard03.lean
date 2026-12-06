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
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (TopologyByExample.ConcentricCircles) × (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic143 (Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic2 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact6 fact7 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h13 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h12 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h13 fact10
    exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact7 fact11 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h16 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h15 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h16 fact10 fact8
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic70 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact7 fact5 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h22 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h21 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h22 fact10 fact8
  exact h21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h26 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h23 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic39 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h26 fact10 fact17
    exact h23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h29 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h28 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h29 fact10
    exact h28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact17 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h34 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h33 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic102 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h34 fact6 fact10 fact8
  exact h33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact5 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h41 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h40 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic39 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h41 fact10 fact25
    exact h40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact26 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic55 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact7 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic16 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact6 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact31 fact7 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact5 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(SecondCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) (SecondCountableTopology TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(SecondCountableTopology (sp2)) :=
  have _h63 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.FranklinCompact.Space)))) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)) : T2Space TopologyByExample.BucketHandle.Space)) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h71 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h70 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) h71 fact43 fact44
  exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic108 (CompactSpace TopologyByExample.BucketHandle.Space) (Countable TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.BucketHandle.Space)) : ∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) fact40 fact42 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(Countable (sp2)) :=
  have _h73 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h74 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Countable (sp2)) ↔ (Countable TopologyByExample.BucketHandle.Space) ∧ (Countable TopologyByExample.FranklinCompact.Space))) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic17 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (SecondCountableTopology TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)) : FirstCountableTopology TopologyByExample.BucketHandle.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BucketHandle.Space) (FirstCountableTopology TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)) : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum)) fact40 fact42 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp2) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp2) ≤ Cardinal.continuum)) fact50 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic31 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact54 fact55 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp2)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.WeightAtMostContinuum (sp2))) fact53 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact54 fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h91 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h92 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic32 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic15 (TopologicalSpace.SeparableSpace (sp2)) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : TopologicalSpace.SeparableSpace (sp2))) fact61 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(FirstCountableTopology (sp2)) :=
  have _h103 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space)))) fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact69 fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h111 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h112 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)))) fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic0 (FrechetUrysohnSpace (sp2)) (TopologyByExample.RadialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)) : TopologyByExample.RadialSpace (sp2))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : SequentialSpace (sp2) :=
  propLogic144 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((SequentialSpace TopologyByExample.BucketHandle.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (FirstCountableTopology TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp2))) ∧ ((CompactSpace TopologyByExample.BucketHandle.Space) → (T2Space TopologyByExample.BucketHandle.Space) → (FirstCountableTopology TopologyByExample.BucketHandle.Space) → (SequentialSpace TopologyByExample.FranklinCompact.Space) → (SequentialSpace (sp2))))) fact40 fact42 fact49 fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space) (SecondCountableTopology TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space)) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic125 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.BucketHandle.Space) → (T2Space TopologyByExample.BucketHandle.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (T2Space TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) → (TopologyByExample.CountablyTightSpace (sp2))))) fact40 fact42 fact75 fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space)) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)) : SequentialSpace TopologyByExample.BucketHandle.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (CompactSpace TopologyByExample.BucketHandle.Space) (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)) : CountablyCompactSpace TopologyByExample.BucketHandle.Space)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) : SeqCompactSpace TopologyByExample.BucketHandle.Space)) fact78 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic56 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact54 fact55 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : SeqCompactSpace (sp2) :=
  propLogic15 (SeqCompactSpace (sp2)) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace (sp2))) fact80 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic17 (T1Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)) : T1Space TopologyByExample.BucketHandle.Space)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space)) fact84 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h142 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h143 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic41 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : T2Space (sp2) :=
  propLogic15 (T2Space (sp2)) (T2Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : T2Space (sp2))) fact42 fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp2)) (SeqCompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)) : ¬(SeqCompactSpace (sp2)))) fact89 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h152 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact55 fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h157 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h158 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(CompletelyNormalSpace (sp2)) :=
  have _h161 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompletelyNormalSpace (sp2)) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)))) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h164 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h165 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)))) fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic75 (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact84 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h172 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h173 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (IndiscreteTopology TopologyByExample.BucketHandle.Space) (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)) : IndiscreteTopology TopologyByExample.BucketHandle.Space)) fact43 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h180 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h181 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (ExtremallyDisconnected TopologyByExample.BucketHandle.Space) (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)) : PreirreducibleSpace TopologyByExample.BucketHandle.Space)) fact43 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h188 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((ExtremallyDisconnected (sp2)) → (ExtremallyDisconnected TopologyByExample.BucketHandle.Space)))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)) : RegularSpace TopologyByExample.BucketHandle.Space)) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (CompactSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic15 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)) : CompletelyRegularSpace TopologyByExample.BucketHandle.Space)) fact108 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space))) fact110 fact42 fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h199 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h200 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h203 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h204 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.BucketHandle.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact40 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h207 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h208 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic32 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact115 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h215 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h216 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic32 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h221 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h222 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic32 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic17 (T1Space TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)) : T1Space TopologyByExample.FranklinCompact.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T1Space TopologyByExample.FranklinCompact.Space) (TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) : TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space)) fact81 fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(DiscreteTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic46 (PreconnectedSpace TopologyByExample.FranklinCompact.Space) (DiscreteTopology TopologyByExample.FranklinCompact.Space) (TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinCompact.Space)) : DiscreteTopology TopologyByExample.FranklinCompact.Space)) fact121 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(PreconnectedSpace (sp2)) :=
  have _h233 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h234 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic32 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PreconnectedSpace (sp2)) ↔ (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (PreconnectedSpace TopologyByExample.FranklinCompact.Space))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : CompactSpace (sp2) :=
  propLogic15 (CompactSpace (sp2)) (CompactSpace TopologyByExample.BucketHandle.Space) (CompactSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : CompactSpace (sp2))) fact40 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(SecondCountableTopology (sp7)) :=
  have _h242 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(Finite (sp7)) :=
  propLogic0 (Finite (sp7)) (SecondCountableTopology (sp7)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp7)) : SecondCountableTopology (sp7))) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(Countable (sp7)) :=
  have _h246 : Nonempty (ℕ → Bool) := inferInstance
  have _h247 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (Countable (sp7)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.ClosedOrdinalCPlus.Space))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h252 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h251 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h252 fact133
    exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact132 fact134 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  have _h254 : Nonempty (ℕ → Bool) := inferInstance
  have _h255 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum))) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.WeightAtMostContinuum (sp7)) :=
  have _h258 : Nonempty (ℕ → Bool) := inferInstance
  have _h259 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h264 : Nonempty (ℕ → Bool) := inferInstance
  have _h265 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h271 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h270 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic108 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h271 fact132 fact133 fact138
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h272 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h269 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h272 fact133 fact141
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h274 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologicalSpace.SeparableSpace (sp7)) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h277 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(FirstCountableTopology (sp7)) :=
  have _h280 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)))) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : T1Space (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h294 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h293 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h294 fact133 fact141
  exact h293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : Finite Bool :=
  have h300 : Finite Bool := inferInstance
  let : Finite Bool := h300
  (by
    let X := Bool
    let h_finite := h300
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : SeqCompactSpace Bool :=
  propLogic50 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact154 fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : SeqCompactSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact157 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic83 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((T1Space TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.RadialSpace (sp7)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((T1Space (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.RadialSpace (sp7)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact151 fact152 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic0 (FrechetUrysohnSpace (sp7)) (TopologyByExample.RadialSpace (sp7)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)) : TopologyByExample.RadialSpace (sp7))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(SequentialSpace (sp7)) :=
  have _h314 : Nonempty (ℕ → Bool) := inferInstance
  have _h315 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((SequentialSpace (sp7)) → (SequentialSpace (ℕ → Bool))) ∧ ((SequentialSpace (sp7)) → (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  have _h318 : Nonempty (ℕ → Bool) := inferInstance
  have _h319 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.CountablyTightSpace (sp7)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp7)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic56 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact132 fact134 fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : SeqCompactSpace (sp7) :=
  propLogic80 (SeqCompactSpace (sp7)) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace (sp7))) fact157 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h326 : Nonempty (ℕ → Bool) := inferInstance
  have _h327 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : T2Space (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : T2Space (sp7) :=
  propLogic80 (T2Space (sp7)) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : T2Space (sp7))) fact169 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp7)) (SeqCompactSpace (sp7)) (T2Space (sp7)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)) : ¬(SeqCompactSpace (sp7)))) fact170 fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact172 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h340 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((PerfectlyNormalSpace (sp7)) → (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h343 : Nonempty (ℕ → Bool) := inferInstance
  have _h344 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp7)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp7)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : FirstCountableTopology (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(Subsingleton Bool) :=
  have h355 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h355
  (by
    let X := Bool
    let h_nontrivial := h355
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((T1Space TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (CompletelyNormalSpace (sp7)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp7)) → (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (DiscreteTopology (ℕ → Bool))))) fact173 fact151 fact178 fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h361 : Nonempty (ℕ → Bool) := inferInstance
  have _h362 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp7)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp7)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h367 : Nonempty (ℕ → Bool) := inferInstance
  have _h368 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic99 (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact188 fact134 fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ZeroDimensionalSpace (sp7) :=
  propLogic80 (ZeroDimensionalSpace (sp7)) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ZeroDimensionalSpace (sp7))) fact187 fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic34 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact157 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic46 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact169 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h385 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((ExtremallyDisconnected (sp7)) → (ExtremallyDisconnected (ℕ → Bool))))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic47 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact195 fact169 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h394 : Nonempty (ℕ → Bool) := inferInstance
  have _h395 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.FSpace (sp7)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp7)) → (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h398 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (CompletelyNormalSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp7))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp7))
  have h397 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) h398 fact181
  exact h397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h402 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h401 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h402 fact133
    exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact199 fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h404 : Nonempty (ℕ → Bool) := inferInstance
  have _h405 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h410 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h409 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic75 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h410 fact133 fact139
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h412 : Nonempty (ℕ → Bool) := inferInstance
  have _h413 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h416 : Nonempty (ℕ → Bool) := inferInstance
  have _h417 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(PreconnectedSpace Bool) :=
  propLogic90 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact147 fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic91 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(PreconnectedSpace (sp7)) :=
  have _h424 : Nonempty (ℕ → Bool) := inferInstance
  have _h425 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (PreconnectedSpace (sp7)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : CompactSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : CompactSpace (sp7) :=
  propLogic80 (CompactSpace (sp7)) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CompactSpace (sp7))) fact209 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(SecondCountableTopology (sp6)) :=
  have h438 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h438
  have h439 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h439
  have _h437 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.ConcentricCircles)))) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogic108 (CompactSpace TopologyByExample.ConcentricCircles) (Countable TopologyByExample.ConcentricCircles) (∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)) : ∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) fact216 fact217 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(Countable (sp6)) :=
  have _h445 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h447 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h447
  have h448 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h448
  have _h446 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (Countable (sp6)) ↔ (Countable TopologyByExample.ConcentricCircles) ∧ (Countable (Circle × Circle)))) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1) : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum)) fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact223 fact225 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic133 (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum)) fact227 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic80 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact222 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic31 (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles)) fact216 fact217 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact231 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic133 (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.WeightAtMostContinuum (Circle × Circle))) fact234 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic80 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact230 fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) fact216 fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h481 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h483 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h483
  have h484 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h484
  have _h482 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have h488 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h488
  have h489 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h489
  have _h487 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((TopologicalSpace.SeparableSpace (sp6)) → (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h493
  have h494 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h494
  have _h492 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : FirstCountableTopology (Circle × Circle) :=
  propLogic133 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact226 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : FirstCountableTopology (sp6) :=
  propLogic80 (FirstCountableTopology (sp6)) (FirstCountableTopology (Circle × Circle)) (FirstCountableTopology TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : FirstCountableTopology (sp6))) fact242 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : FrechetUrysohnSpace (sp6) :=
  propLogic11 (FirstCountableTopology (sp6)) (FrechetUrysohnSpace (sp6)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)) : FrechetUrysohnSpace (sp6))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : SequentialSpace (Circle × Circle) :=
  propLogic135 _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)) : ((SequentialSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace Circle) → (SequentialSpace (Circle × Circle))))) fact223 fact225 fact226 fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : SequentialSpace (sp6) :=
  propLogic145 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((SequentialSpace TopologyByExample.ConcentricCircles) → (CompactSpace (Circle × Circle)) → (T2Space (Circle × Circle)) → (FirstCountableTopology (Circle × Circle)) → (SequentialSpace (sp6))) ∧ ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (FirstCountableTopology TopologyByExample.ConcentricCircles) → (SequentialSpace (Circle × Circle)) → (SequentialSpace (sp6))))) fact216 fact217 fact242 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FirstCountableTopology TopologyByExample.ConcentricCircles) (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)) : FrechetUrysohnSpace TopologyByExample.ConcentricCircles)) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)) : SequentialSpace TopologyByExample.ConcentricCircles)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles)) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic136 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))))) fact223 fact225 fact254 fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic146 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.ConcentricCircles) → (T2Space TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace (Circle × Circle)) → (TopologyByExample.CountablyTightSpace (sp6))) ∧ ((CompactSpace (Circle × Circle)) → (T2Space (Circle × Circle)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) → (TopologyByExample.CountablyTightSpace (Circle × Circle)) → (TopologyByExample.CountablyTightSpace (sp6))))) fact216 fact217 fact252 fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : TopologyByExample.RadialSpace (sp6) :=
  propLogic11 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (CountablyCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)) : CountablyCompactSpace TopologyByExample.ConcentricCircles)) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic39 (CountablyCompactSpace TopologyByExample.ConcentricCircles) (SequentialSpace TopologyByExample.ConcentricCircles) (SeqCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) : SeqCompactSpace TopologyByExample.ConcentricCircles)) fact251 fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : SeqCompactSpace Circle :=
  propLogic39 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact247 fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : SeqCompactSpace (Circle × Circle) :=
  propLogic133 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact260 fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : SeqCompactSpace (sp6) :=
  propLogic80 (SeqCompactSpace (sp6)) (SeqCompactSpace (Circle × Circle)) (SeqCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : SeqCompactSpace (sp6))) fact259 fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic17 (T1Space TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)) : T1Space TopologyByExample.ConcentricCircles)) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact263 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h543 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h545 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h545
  have h546 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h546
  have _h544 : Nonempty (Circle × Circle) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : T2Space (Circle × Circle) :=
  propLogic133 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact225 fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T2Space (sp6) :=
  propLogic80 (T2Space (sp6)) (T2Space (Circle × Circle)) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : T2Space (sp6))) fact217 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact269 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 (CompactSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)) : SigmaCompactSpace TopologyByExample.ConcentricCircles)) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (LindelofSpace TopologyByExample.ConcentricCircles) (SigmaCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)) : LindelofSpace TopologyByExample.ConcentricCircles)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)) : ∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) (LindelofSpace TopologyByExample.ConcentricCircles) (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)) : HereditarilyLindelofSpace TopologyByExample.ConcentricCircles)) fact272 fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(PerfectlyNormalSpace (sp6)) :=
  have h564 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h564
  have h565 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h565
  have _h563 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.ConcentricCircles)))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : T1Space Circle :=
  propLogic17 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : T1Space (Circle × Circle) :=
  propLogic133 (T1Space Circle) (T1Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)) : T1Space (Circle × Circle))) fact276 fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact223 fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h576 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic141 _ _ ((«conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)) : ((DiscreteTopology (Circle × Circle)) → (DiscreteTopology Circle)))) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic147 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((T1Space (Circle × Circle)) → (FirstCountableTopology (Circle × Circle)) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.ConcentricCircles) ∨ (DiscreteTopology (Circle × Circle))) ∧ ((T1Space TopologyByExample.ConcentricCircles) → (FirstCountableTopology TopologyByExample.ConcentricCircles) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace (Circle × Circle)) ∨ (DiscreteTopology TopologyByExample.ConcentricCircles)))) fact274 fact277 fact243 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic21 (CompletelyNormalSpace (sp6)) (TopologyByExample.HereditarilyParacompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6)) : CompletelyNormalSpace (sp6))) fact269 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) (TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)) : TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h583 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h585 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h585
  have h586 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h586
  have _h584 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (Circle × Circle))))) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles)) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogic75 (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact263 fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h593 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h595 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h595
  have h596 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h596
  have _h594 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic17 (T0Space TopologyByExample.ConcentricCircles) (T1Space TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)) : T0Space TopologyByExample.ConcentricCircles)) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)) : TotallyDisconnectedSpace TopologyByExample.ConcentricCircles)) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic64 (T0Space TopologyByExample.ConcentricCircles) (TotallySeparatedSpace TopologyByExample.ConcentricCircles) (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)) : TotallySeparatedSpace TopologyByExample.ConcentricCircles)) fact288 fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h605 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h607 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h607
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h608
  have _h606 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace TopologyByExample.ConcentricCircles) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.ConcentricCircles) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles)) fact217 fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(ExtremallyDisconnected (sp6)) :=
  have h614 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h614
  have h615 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h615
  have _h613 : Nonempty (Circle × Circle) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected TopologyByExample.ConcentricCircles)))) fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic16 (CompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles)) fact216 fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)) : CompletelyRegularSpace TopologyByExample.ConcentricCircles)) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.ConcentricCircles) (TopologyByExample.FSpace TopologyByExample.ConcentricCircles) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) (T2Space TopologyByExample.ConcentricCircles) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles))) fact295 fact217 fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h624 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h626 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h626
  have h627 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h627
  have _h625 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (Circle × Circle))))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h630 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h632 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h632
  have h633 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h633
  have _h631 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.ConcentricCircles) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ ((CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact216 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h636 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h638 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h638
  have h639 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h639
  have _h637 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact223 fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic133 (TopologyByExample.EberleinCompactSpace Circle) (TopologyByExample.EberleinCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.EberleinCompactSpace (Circle × Circle))) fact301 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic80 (TopologyByExample.EberleinCompactSpace (sp6)) (TopologyByExample.EberleinCompactSpace (Circle × Circle)) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : TopologyByExample.EberleinCompactSpace (sp6))) fact300 fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConcentricCircles)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles)) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic133 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact305 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic80 (TopologyByExample.CorsonCompactSpace (sp6)) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : TopologyByExample.CorsonCompactSpace (sp6))) fact304 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(PreconnectedSpace (sp6)) :=
  have _h656 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h658 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h658
  have h659 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h659
  have _h657 : Nonempty (Circle × Circle) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : (PreconnectedSpace (sp6)) ↔ (PreconnectedSpace TopologyByExample.ConcentricCircles) ∧ (PreconnectedSpace (Circle × Circle)))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : CompactSpace (Circle × Circle) :=
  propLogic133 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact223 fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : CompactSpace (sp6) :=
  propLogic80 (CompactSpace (sp6)) (CompactSpace (Circle × Circle)) (CompactSpace TopologyByExample.ConcentricCircles) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) : CompactSpace (sp6))) fact216 fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(SecondCountableTopology (sp0)) :=
  have _h671 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic108 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (Countable TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) fact317 fact318 fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(Countable (sp0)) :=
  have _h677 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h678 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (Countable (sp0)) ↔ (Countable TopologyByExample.LexicographicIntervalCantor.Space) ∧ (Countable TopologyByExample.LexicographicCubeKappa.Space))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h681 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h682 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic80 (TopologyByExample.WeightAtMostContinuum (sp0)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.WeightAtMostContinuum (sp0))) fact324 fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact317 fact318 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h691 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h692 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space))) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h695 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h698 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(FirstCountableTopology (sp0)) :=
  have _h701 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic17 (T1Space TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : T1Space TopologyByExample.LexicographicIntervalCantor.Space)) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h708 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h707 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h708 fact335 fact327
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic83 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact334 fact336 fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic0 (FrechetUrysohnSpace (sp0)) (TopologyByExample.RadialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)) : TopologyByExample.RadialSpace (sp0))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic70 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact318 fact325 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(SequentialSpace (sp0)) :=
  have _h714 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h715 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h718 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h719 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h725 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h722 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) h725 fact343 fact345
    exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h729 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h726 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h729 fact335 fact347
    exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : SeqCompactSpace (sp0) :=
  propLogic80 (SeqCompactSpace (sp0)) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : SeqCompactSpace (sp0))) fact346 fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h732 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h733 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic101 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space)))) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : T2Space (sp0) :=
  propLogic80 (T2Space (sp0)) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : T2Space (sp0))) fact333 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp0)) (SeqCompactSpace (sp0)) (T2Space (sp0)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)) : ¬(SeqCompactSpace (sp0)))) fact352 fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact355 fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h748 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h752 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h751 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic102 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h752 fact317 fact335 fact327
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h753 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h754 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact347 fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) → (CompletelyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∨ (DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (CompletelyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∨ (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact361 fact334 fact362 fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h766 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h765 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h766 fact335
    exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact318 fact366 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h769 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h770 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h773 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h774 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ZeroDimensionalSpace (sp0) :=
  propLogic80 (ZeroDimensionalSpace (sp0)) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ZeroDimensionalSpace (sp0))) fact371 fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic55 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact333 fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h783 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((ExtremallyDisconnected (sp0)) → (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space)) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact377 fact318 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h790 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h791 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h794 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h793 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h794 fact365
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h798 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h797 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h798 fact335 fact327
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h800 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h801 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space))) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact325 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h808 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h809 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h812 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h813 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(PreconnectedSpace (sp0)) :=
  have _h816 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h817 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : (PreconnectedSpace (sp0)) ↔ (PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space))) fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : CompactSpace (sp0) :=
  propLogic80 (CompactSpace (sp0)) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)) : CompactSpace (sp0))) fact344 fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact391 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(Finite (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (Finite (sp8)) ↔ (Finite TopologyByExample.BetaHalfLineRemainder.Space) ∧ (Finite Bool))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.SeparableSpace Bool))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(Countable (sp8)) :=
  propLogic0 (Countable (sp8)) (TopologicalSpace.SeparableSpace (sp8)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp8)) : TopologicalSpace.SeparableSpace (sp8))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic7 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space)) fact399 fact400 fact391 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum))) fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.WeightAtMostContinuum Bool))) fact404 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologicalSpace.MetrizableSpace (sp8)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.MetrizableSpace Bool))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact400 fact391 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(FirstCountableTopology (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) ∧ (FirstCountableTopology Bool))) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineRemainder.Space)) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic16 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic18 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space))) fact399 fact414 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact412 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact416 fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (FrechetUrysohnSpace (sp8)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (FrechetUrysohnSpace Bool))) fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact401 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact420 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(SequentialSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (SequentialSpace (sp8)) ↔ (SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SequentialSpace Bool))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.CountablyTightSpace (sp8)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CountablyTightSpace Bool))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400 fact391 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.RadialSpace (sp8)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.RadialSpace Bool))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(SeqCompactSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SeqCompactSpace Bool))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic13 (Finite Bool) (TopologyByExample.HasNontrivialConvergentSequence Bool) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Bool) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence Bool)))) fact415 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat Bool) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.ContainsBetaNat Bool)))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic17 (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact433 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (PerfectlyNormalSpace Bool))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact391 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilyParacompactSpace (sp8)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (CompletelyNormalSpace (sp8)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompletelyNormalSpace Bool))) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilySeparableSpace Bool))) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact444 fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact443 fact391 fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.ScatteredSpace Bool))) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (ZeroDimensionalSpace (sp8)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ZeroDimensionalSpace Bool))) fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact444 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (ExtremallyDisconnected (sp8)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ExtremallyDisconnected Bool))) fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ExtremallyDisconnected Bool :=
  propLogic11 (DiscreteTopology Bool) (ExtremallyDisconnected Bool) (fun _ ↦ («conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)) : ExtremallyDisconnected Bool)) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : TopologyByExample.FSpace Bool :=
  propLogic11 (ExtremallyDisconnected Bool) (TopologyByExample.FSpace Bool) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Bool)) : TopologyByExample.FSpace Bool)) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologyByExample.FSpace (sp8) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.FSpace (sp8)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.FSpace Bool))) fact399 fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h941 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h940 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) h941 fact437
  exact h940
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic132 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))) fact400 fact154 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.DyadicSpace (sp8)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.DyadicSpace Bool))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact404 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.EberleinCompactSpace Bool))) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CorsonCompactSpace Bool))) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(PreconnectedSpace (sp8)) :=
  have _h954 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have h956 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h956
  have _h955 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h956
    exact (inferInstance))
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : ((PreconnectedSpace (sp8)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : CompactSpace (sp8) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (CompactSpace (sp8)) ↔ (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompactSpace Bool))) fact400 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : T2Space (sp8) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)) : (T2Space (sp8)) ↔ (T2Space TopologyByExample.BetaHalfLineRemainder.Space) ∧ (T2Space Bool))) fact391 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(Finite (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Finite (sp1)) ↔ (Finite TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (Finite (OnePoint TopologyByExample.RationalSequence)))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum))) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)))) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(FirstCountableTopology (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)))) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(SequentialSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h990 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h989 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h990 fact133
    exact h989
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence))) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : TopologyByExample.RadialSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)))) fact479 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : SeqCompactSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact166 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact166 fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence))))) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)) : ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space (OnePoint TopologyByExample.RationalSequence))))) fact488 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)) : ¬(SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact490 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))))) fact487 fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic148 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(NormalSpace TopologyByExample.RationalSequence))) fact495 fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)) : ((CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (NormalSpace TopologyByExample.RationalSequence)))) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)))) fact165 fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace TopologyByExample.RationalSequence)) fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic51 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)) : ZeroDimensionalSpace TopologyByExample.RationalSequence)) fact488 fact505 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic88 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)) : ((ZeroDimensionalSpace TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence))))) fact506 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ZeroDimensionalSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)))) fact189 fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic63 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact132 fact134 fact466 fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence)))) fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence)))) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint TopologyByExample.RationalSequence)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h1044 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h1043 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) h1044 fact498
  exact h1043
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic107 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)))) fact132 fact513 fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic17 (T1Space TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : T1Space TopologyByExample.ClosedOrdinalCPlus.Space)) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T1Space TopologyByExample.ClosedOrdinalCPlus.Space) (TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact165 fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : T1Space TopologyByExample.RationalSequence :=
  propLogic17 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)) : T1Space TopologyByExample.RationalSequence)) fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)) : (T1Space (OnePoint TopologyByExample.RationalSequence)) ↔ (T1Space TopologyByExample.RationalSequence))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence))) fact502 fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : TotallyDisconnectedSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)))) fact520 fact523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(DiscreteTopology (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (DiscreteTopology (OnePoint TopologyByExample.RationalSequence)))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(PreconnectedSpace (sp1)) :=
  propLogic46 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TotallyDisconnectedSpace (sp1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)) : DiscreteTopology (sp1))) fact524 fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : CompactSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact132 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : T2Space (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (T2Space (OnePoint TopologyByExample.RationalSequence)))) fact134 fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(Finite (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (Finite (sp5)) ↔ (Finite TopologyByExample.DoubleArrow) ∧ (Finite (OnePoint (WithDiscreteTopology ℝ))))) fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1085 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1085
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1085
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact534 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(Countable (sp5)) :=
  propLogic0 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic103 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum))) fact541 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1099 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1098 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h1099 fact545
    exact h1098
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic31 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact546 fact548 fact541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic31 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact550 fact551 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))))) fact549 fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact554 fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact533 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(FirstCountableTopology (sp5)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic122 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact550 fact551 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : FrechetUrysohnSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))))) fact561 fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : SequentialSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))))) fact565 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1134 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1133 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1134 fact545
    exact h1133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1135 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h1132 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h1135 fact568 fact554
    exact h1132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))))) fact570 fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : TopologyByExample.RadialSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))))) fact573 fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1150 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1147 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic39 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h1150 fact568 fact576
    exact h1147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : SeqCompactSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact577 fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : T1Space TopologyByExample.DoubleArrow :=
  propLogic17 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic44 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact565 fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow)) fact580 fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))))) fact583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic55 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact551 fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) ∨ (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))))) fact585 fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact588 fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1177 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1176 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic56 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1177 fact546 fact568 fact560
    exact h1176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact591 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1181 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h1180 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic17 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1181 fact568
    exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1184 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1184
  have h1185 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1184
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1185
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1184
    let h_infinite := h1185
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : CompletelyNormalSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))))) fact593 fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic44 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)) : Countable TopologyByExample.DoubleArrow)) fact599 fact600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic51 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact548 fact603 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ZeroDimensionalSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))))) fact605 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic63 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) fact546 fact548 fact531 fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.FSpace TopologyByExample.DoubleArrow)) fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected TopologyByExample.DoubleArrow) ∧ (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))))) fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))))) fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h1215 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h1214 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic123 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h1215 fact550 fact562 fact535
  exact h1214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic107 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)))) fact546 fact550 fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact560 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))))) fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact616 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact554 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) : T1Space (OnePoint (WithDiscreteTopology ℝ)))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) fact621 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : TotallyDisconnectedSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TotallyDisconnectedSpace (sp5)) ↔ (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) ∧ (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))))) fact603 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(DiscreteTopology (sp5)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (DiscreteTopology (sp5)) ↔ (DiscreteTopology TopologyByExample.DoubleArrow) ∧ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))))) fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(PreconnectedSpace (sp5)) :=
  propLogic46 (PreconnectedSpace (sp5)) (DiscreteTopology (sp5)) (TotallyDisconnectedSpace (sp5)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)) : DiscreteTopology (sp5))) fact624 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : CompactSpace (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (CompactSpace (sp5)) ↔ (CompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace (OnePoint (WithDiscreteTopology ℝ))))) fact546 fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : T2Space (sp5) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (T2Space (sp5)) ↔ (T2Space TopologyByExample.DoubleArrow) ∧ (T2Space (OnePoint (WithDiscreteTopology ℝ))))) fact548 fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1249 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1249
  have h1250 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1249
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1250
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1249
    let h_infinite := h1250
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (Finite (sp3)) ↔ (Finite (OnePoint (WithDiscreteTopology ℝ))) ∧ (Finite TopologyByExample.LexicographicSquare))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic53 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact543 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1263 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h1262 : CompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h1263 fact636
    exact h1262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1266 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h1265 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1266 fact636
    exact h1265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1267 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h1264 : T2Space TopologyByExample.LexicographicSquare := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h1267 fact638
    exact h1264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic31 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact637 fact639 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare))) fact552 fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare))) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ¬(FirstCountableTopology (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : FrechetUrysohnSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare))) fact563 fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : SequentialSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (SequentialSpace (sp3)) ↔ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace TopologyByExample.LexicographicSquare))) fact566 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare))) fact571 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : TopologyByExample.RadialSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare))) fact574 fact652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1296 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h1293 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h1296 fact638 fact654
    exact h1293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : SeqCompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare))) fact578 fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic25 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))) fact578 fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare)))) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic55 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)))) fact586 fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PerfectlyNormalSpace TopologyByExample.LexicographicSquare))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1310 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h1309 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic56 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1310 fact637 fact638 fact645
    exact h1309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare))) fact562 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h1314 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h1313 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h1314 fact638
    exact h1313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : CompletelyNormalSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare))) fact595 fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare))) fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)) : ParacompactSpace TopologyByExample.LexicographicSquare)) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic74 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact669 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact668 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic22 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) fact667 fact639 fact672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare))) fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicSquare))) fact672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic34 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) : Finite (OnePoint (WithDiscreteTopology ℝ)))) fact578 fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)))) fact551 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) ∧ (ExtremallyDisconnected TopologyByExample.LexicographicSquare))) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic47 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))))) fact679 fact551 fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.FSpace TopologyByExample.LexicographicSquare))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))) fact550 fact637 fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact595 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare))) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h1353 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h1350 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic78 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h1353 fact669 fact638 fact686
  exact h1350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare))) fact688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare))) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : ¬(PreconnectedSpace (sp3)) :=
  have _h1359 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1360 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : CompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (CompactSpace (sp3)) ↔ (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompactSpace TopologyByExample.LexicographicSquare))) fact550 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : T2Space (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)) : (T2Space (sp3)) ↔ (T2Space (OnePoint (WithDiscreteTopology ℝ))) ∧ (T2Space TopologyByExample.LexicographicSquare))) fact551 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : ¬(Finite (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp4)) ↔ (Finite (OnePoint (WithDiscreteTopology ℝ))) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic53 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact543 fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1380 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1379 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h1380 fact700
    exact h1379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact701 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic31 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne))) fact699 fact703 fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact552 fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : ¬(FirstCountableTopology (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : ¬(SequentialSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SequentialSpace (sp4)) ↔ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)))) fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact716 fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact714 fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h1406 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h1397 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic36 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h1406 fact713 fact719
  exact h1397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h1410 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h1409 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic11 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h1410 fact713
    exact h1409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : TopologyByExample.RadialSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact574 fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : SeqCompactSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact578 fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic55 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact586 fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact716 fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1433 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1432 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic17 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h1433 fact700
    exact h1432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic105 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)) : ((CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact734 fact701 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : CompletelyNormalSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact595 fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact621 fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact738 fact714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic51 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact701 fact741 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic88 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact742 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ZeroDimensionalSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact606 fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))) fact550 fact699 fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : ¬(PreconnectedSpace (sp4)) :=
  have _h1467 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1468 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : CompactSpace (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp4)) ↔ (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact550 fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : T2Space (sp4) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp4)) ↔ (T2Space (OnePoint (WithDiscreteTopology ℝ))) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact551 fact703
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨fact1, fact4, fact2, fact5, fact9, fact12, fact13, fact8, fact15, fact14, fact16, fact11, fact18, fact0, fact20, fact21, fact22, fact19, fact23, fact24, fact27, fact29, fact32, fact10, fact33, fact35, fact34, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false fact1) (dec_false fact4) (dec_false fact2) (dec_true fact5) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact8) (dec_false fact15) (dec_false fact14) (dec_false fact16) (dec_true fact11) (dec_true fact18) (dec_true fact0) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact19) (dec_false fact23) (dec_false fact24) (dec_false fact27) (dec_false fact29) (dec_false fact32) (dec_true fact10) (dec_false fact33) (dec_false fact35) (dec_false fact34) (dec_true fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨fact6, fact7⟩, realises17⟩
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact39, fact47, fact52, fact57, fact60, fact63, fact64, fact67, fact72, fact73, fact76, fact71, fact83, fact88, fact90, fact93, fact95, fact96, fact97, fact100, fact104, fact107, fact112, fact113, fact114, fact117, fact119, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false fact39) (dec_false fact47) (dec_true fact52) (dec_true fact57) (dec_false fact60) (dec_true fact63) (dec_true fact64) (dec_false fact67) (dec_false fact72) (dec_true fact73) (dec_true fact76) (dec_false fact71) (dec_true fact83) (dec_true fact88) (dec_false fact90) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact104) (dec_false fact107) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact117) (dec_false fact119) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact125, fact89⟩, realises39⟩
-- 0000000000001100000010000000: product(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact129, fact131, fact136, fact137, fact140, fact144, fact145, fact146, fact161, fact163, fact164, fact160, fact167, fact168, fact171, fact174, fact175, fact181, fact183, fact185, fact190, fact193, fact197, fact198, fact201, fact204, fact205, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  Core.mk_realises 1060864 (dec_false fact129) (dec_false fact131) (dec_false fact136) (dec_false fact137) (dec_false fact140) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact160) (dec_true fact167) (dec_true fact168) (dec_false fact171) (dec_false fact174) (dec_false fact175) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_true fact190) (dec_false fact193) (dec_false fact197) (dec_false fact198) (dec_false fact201) (dec_false fact204) (dec_false fact205) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact210, fact170⟩, realises41⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨fact215, fact220, fact229, fact236, fact239, fact240, fact241, fact244, fact245, fact249, fact256, fact257, fact262, fact267, fact270, fact275, fact282, fact281, fact284, fact287, fact291, fact293, fact297, fact298, fact299, fact303, fact307, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false fact215) (dec_false fact220) (dec_true fact229) (dec_true fact236) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact244) (dec_true fact245) (dec_true fact249) (dec_true fact256) (dec_true fact257) (dec_true fact262) (dec_true fact267) (dec_false fact270) (dec_false fact275) (dec_false fact282) (dec_false fact281) (dec_false fact284) (dec_false fact287) (dec_false fact291) (dec_false fact293) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact303) (dec_true fact307) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨fact311, fact269⟩, realises55⟩
-- 0001000000001100000010000000: product(lexicographic-interval-cantor, lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) := ⟨fact316, fact321, fact323, fact326, fact329, fact330, fact331, fact332, fact339, fact341, fact342, fact338, fact349, fact351, fact353, fact358, fact360, fact365, fact369, fact370, fact373, fact376, fact379, fact380, fact383, fact386, fact387, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  Core.mk_realises 1060872 (dec_false fact316) (dec_false fact321) (dec_false fact323) (dec_true fact326) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact338) (dec_true fact349) (dec_true fact351) (dec_false fact353) (dec_false fact358) (dec_false fact360) (dec_false fact365) (dec_false fact369) (dec_false fact370) (dec_true fact373) (dec_false fact376) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact386) (dec_false fact387) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact390, fact352⟩, realises66⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact395, fact398, fact403, fact406, fact408, fact397, fact409, fact411, fact419, fact423, fact425, fact427, fact428, fact430, fact431, fact436, fact439, fact440, fact442, fact449, fact450, fact452, fact455, fact457, fact458, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact395) (dec_false fact398) (dec_false fact403) (dec_true fact406) (dec_false fact408) (dec_false fact397) (dec_false fact409) (dec_false fact411) (dec_false fact419) (dec_false fact423) (dec_false fact425) (dec_false fact427) (dec_false fact428) (dec_false fact430) (dec_true fact431) (dec_false fact436) (dec_false fact439) (dec_false fact440) (dec_false fact442) (dec_false fact449) (dec_false fact450) (dec_false fact452) (dec_true fact455) (dec_false fact457) (dec_false fact458) (dec_false fact461) (dec_false fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨fact464, fact465⟩, realises76⟩
-- 0000000000011100000110000000: sum(closed-ordinal-c-plus, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact467, fact469, fact470, fact471, fact472, fact468, fact473, fact474, fact476, fact477, fact478, fact482, fact484, fact486, fact492, fact493, fact494, fact499, fact500, fact503, fact508, fact511, fact512, fact515, fact516, fact517, fact518, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  Core.mk_realises 1587200 (dec_false fact467) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact468) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact482) (dec_true fact484) (dec_true fact486) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact499) (dec_false fact500) (dec_true fact503) (dec_true fact508) (dec_false fact511) (dec_false fact512) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact528, fact529⟩, realises100⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact532, fact539, fact544, fact553, fact556, fact538, fact558, fact559, fact564, fact567, fact572, fact575, fact579, fact584, fact587, fact590, fact592, fact596, fact598, fact602, fact607, fact610, fact611, fact613, fact615, fact618, fact620, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false fact532) (dec_false fact539) (dec_true fact544) (dec_true fact553) (dec_false fact556) (dec_false fact538) (dec_false fact558) (dec_false fact559) (dec_true fact564) (dec_true fact567) (dec_true fact572) (dec_true fact575) (dec_true fact579) (dec_true fact584) (dec_false fact587) (dec_false fact590) (dec_true fact592) (dec_true fact596) (dec_false fact598) (dec_false fact602) (dec_true fact607) (dec_false fact610) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact618) (dec_false fact620) (dec_false fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact627, fact628⟩, realises107⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact630, fact632, fact635, fact641, fact642, fact631, fact643, fact644, fact647, fact649, fact651, fact653, fact656, fact658, fact660, fact661, fact663, fact665, fact666, fact674, fact675, fact678, fact681, fact682, fact684, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false fact630) (dec_false fact632) (dec_true fact635) (dec_true fact641) (dec_false fact642) (dec_false fact631) (dec_false fact643) (dec_false fact644) (dec_true fact647) (dec_true fact649) (dec_true fact651) (dec_true fact653) (dec_true fact656) (dec_true fact658) (dec_false fact660) (dec_false fact661) (dec_true fact663) (dec_true fact665) (dec_false fact666) (dec_false fact674) (dec_false fact675) (dec_false fact678) (dec_false fact681) (dec_false fact682) (dec_false fact684) (dec_false fact689) (dec_false fact690) (dec_false fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact692, fact693⟩, realises120⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact694, fact696, fact698, fact705, fact706, fact695, fact707, fact708, fact711, fact712, fact721, fact723, fact726, fact727, fact729, fact730, fact733, fact736, fact737, fact740, fact744, fact745, fact746, fact747, fact748, fact751, fact752, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact694) (dec_false fact696) (dec_true fact698) (dec_true fact705) (dec_false fact706) (dec_false fact695) (dec_false fact707) (dec_false fact708) (dec_false fact711) (dec_false fact712) (dec_false fact721) (dec_true fact723) (dec_true fact726) (dec_true fact727) (dec_false fact729) (dec_false fact730) (dec_false fact733) (dec_true fact736) (dec_false fact737) (dec_true fact740) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact751) (dec_false fact752) (dec_false fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact754, fact755⟩, realises121⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
