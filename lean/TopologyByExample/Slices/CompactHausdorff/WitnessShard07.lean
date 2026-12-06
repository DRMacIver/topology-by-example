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
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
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
public import TopologyByExample.Theorems.AlexandrovSpaces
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T1Space TopologyByExample.SineInsertionConstruction.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h6 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h5 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic24 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h6 fact2 fact3
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic21 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact1 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Finite (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Finite (sp3)) ↔ (Finite TopologyByExample.LexicographicCubeKappa.Space) ∧ (Finite TopologyByExample.SineInsertionConstruction.Space))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h13 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h12 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h13 fact8
    exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact7 fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(Countable (sp3)) :=
  propLogic1 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space))) fact15 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact19 fact7 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h31 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h30 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic51 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h31 fact8 fact20
  exact h30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(FirstCountableTopology (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) ∧ (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic66 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact7 fact15 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(SequentialSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SequentialSpace TopologyByExample.SineInsertionConstruction.Space))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h45 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h44 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic51 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h45 fact8 fact20
  exact h44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space)) fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.RadialSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space))) fact9 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h59 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h56 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h59 fact8 fact36
    exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (SequentialSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)) : SequentialSpace TopologyByExample.SineInsertionConstruction.Space)) fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (SequentialSpace TopologyByExample.SineInsertionConstruction.Space) (SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space)) fact38 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : SeqCompactSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact37 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic34 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space)) fact39 fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)) fact44 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic86 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h76 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h75 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h76 fact8
    exact h75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space)) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ¬(CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space)))) fact48 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact36 fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h91 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h90 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic83 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h91 fact19 fact8 fact20
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : CompletelyNormalSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact47 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) : DiscreteTopology TopologyByExample.SineInsertionConstruction.Space)) fact2 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic71 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact1 fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space))) fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T2Space TopologyByExample.SineInsertionConstruction.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic58 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact39 fact64 fact43 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space)) fact2 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) ∧ (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : RegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact70 fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space))) fact72 fact64 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space))) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)))) fact19 fact39 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact15 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(PreconnectedSpace (sp3)) :=
  have _h144 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h145 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : CompactSpace (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact19 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : T2Space (sp3) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.LexicographicCubeKappa.Space) ∧ (T2Space TopologyByExample.SineInsertionConstruction.Space))) fact7 fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(Finite (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (Finite (sp5)) ↔ (Finite TopologyByExample.FortTwoToC.Space) ∧ (Finite TopologyByExample.LexicographicSquare))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact94 fact91 fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact91 fact93 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(Countable (sp5)) :=
  propLogic1 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact94 fact91 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact94 fact91 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact94 fact91 fact105 fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(FirstCountableTopology (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare))) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : FrechetUrysohnSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare))) fact92 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : SequentialSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.LexicographicSquare))) fact112 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare))) fact115 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.RadialSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare))) fact93 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h216 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h215 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h216 fact120
    exact h215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h219 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h218 : CompactSpace TopologyByExample.LexicographicSquare := propLogic3 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h219 fact120
    exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h221 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h214 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h221 fact121 fact123
    exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : SeqCompactSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare))) fact105 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic12 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact105 fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare)))) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact128 fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic14 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)))) fact130 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact135 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace TopologyByExample.LexicographicSquare))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h245 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h244 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h245 fact122 fact121 fact109
    exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare))) fact128 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h249 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h248 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h249 fact121
    exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : CompletelyNormalSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare))) fact129 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)) : ParacompactSpace TopologyByExample.LexicographicSquare)) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h260 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h259 : T2Space TopologyByExample.LexicographicSquare := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h260 fact121
    exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic70 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact147 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact146 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic41 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) fact144 fact145 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicSquare))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact105 fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact91 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.LexicographicSquare))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact157 fact91 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact159 fact91 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.LexicographicSquare))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h287 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h286 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h287 fact115 fact101
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))) fact94 fact122 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h298 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h295 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic121 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h298 fact147 fact121 fact167
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare))) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(PreconnectedSpace (sp5)) :=
  have _h304 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h305 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((PreconnectedSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : CompactSpace (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (CompactSpace (sp5)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.LexicographicSquare))) fact94 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : T2Space (sp5) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)) : (T2Space (sp5)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.LexicographicSquare))) fact91 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(Finite (sp8)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (Finite (sp8)) ↔ (Finite Circle) ∧ (Finite TopologyByExample.LexicographicHilbertCube))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)) : ∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace Circle) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(Countable (sp8)) :=
  propLogic1 (Countable (sp8)) (TopologicalSpace.SeparableSpace (sp8)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp8)) : TopologicalSpace.SeparableSpace (sp8))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : T2Space Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : FirstCountableTopology Circle :=
  propLogic3 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact181 fact183 fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum)) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic6 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum))) fact185 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : CountablyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : SecondCountableTopology Circle :=
  propLogic34 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact189 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h340 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h339 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) h340 fact193
    exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h343 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h342 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h343 fact193
    exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h344 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h341 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) h344 fact195
    exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogic7 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicHilbertCube) (T2Space TopologyByExample.LexicographicHilbertCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube)) fact194 fact196 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube))) fact192 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)) : ∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 (CompactSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube)) fact194 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologicalSpace.MetrizableSpace (sp8)) ↔ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology Circle) ∧ (FirstCountableTopology TopologyByExample.LexicographicHilbertCube))) fact184 fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : FrechetUrysohnSpace Circle :=
  propLogic4 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube)) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : FrechetUrysohnSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (FrechetUrysohnSpace (sp8)) ↔ (FrechetUrysohnSpace Circle) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube))) fact205 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : SequentialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (SequentialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)) : SequentialSpace TopologyByExample.LexicographicHilbertCube)) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : SequentialSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (SequentialSpace (sp8)) ↔ (SequentialSpace Circle) ∧ (SequentialSpace TopologyByExample.LexicographicHilbertCube))) fact208 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic3 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube) (SequentialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube)) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.CountablyTightSpace (sp8)) ↔ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube))) fact212 fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : TopologyByExample.RadialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube)) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.RadialSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.RadialSpace (sp8)) ↔ (TopologyByExample.RadialSpace Circle) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube))) fact215 fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : SeqCompactSpace Circle :=
  propLogic11 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact208 fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube)) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h389 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h386 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) h389 fact195 fact219
    exact h386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : SeqCompactSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace Circle) ∧ (SeqCompactSpace TopologyByExample.LexicographicHilbertCube))) fact218 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : TopologyByExample.DyadicSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact181 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic52 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact222 fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : ((TopologyByExample.HasNontrivialConvergentSequence Circle) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence Circle) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicHilbertCube)))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : PerfectlyNormalSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : CompletelyNormalSpace Circle :=
  propLogic3 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic14 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic14 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) : ¬(Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : ((TopologyByExample.ContainsBetaNat Circle) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat Circle) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube)))) fact227 fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (SigmaCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube)) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 (LindelofSpace TopologyByExample.LexicographicHilbertCube) (SigmaCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) : LindelofSpace TopologyByExample.LexicographicHilbertCube)) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)) : ∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) (LindelofSpace TopologyByExample.LexicographicHilbertCube) (PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) : HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube)) fact231 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace Circle) ∧ (PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h421 : (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicHilbertCube := h1
      let : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
    have h420 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic17 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h421 fact194 fact195 fact203
    exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.HereditarilyParacompactSpace (sp8)) ↔ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube))) fact235 fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h425 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h424 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h425 fact195
    exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : CompletelyNormalSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (CompletelyNormalSpace (sp8)) ↔ (CompletelyNormalSpace Circle) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube))) fact226 fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(DiscreteTopology Circle) :=
  propLogic24 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact181 fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic16 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact242 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicHilbertCube))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic58 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact181 fact183 fact182 fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (ZeroDimensionalSpace (sp8)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : PreconnectedSpace Circle :=
  propLogic3 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(PreirreducibleSpace Circle) :=
  propLogic21 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact183 fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(ExtremallyDisconnected Circle) :=
  propLogic24 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact251 fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (ExtremallyDisconnected (sp8)) ↔ (ExtremallyDisconnected Circle) ∧ (ExtremallyDisconnected TopologyByExample.LexicographicHilbertCube))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : RegularSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : CompletelyRegularSpace Circle :=
  propLogic9 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact256 fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic22 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact258 fact183 fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.FSpace (sp8)) ↔ (TopologyByExample.FSpace Circle) ∧ (TopologyByExample.FSpace TopologyByExample.LexicographicHilbertCube))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : ((CompactSpace Circle) → (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace Circle) → (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ ((CompactSpace Circle) → (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)))) fact181 fact194 fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.DyadicSpace (sp8)) ↔ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := by
  have h470 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) → (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicHilbertCube
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube := h1
    let : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
  have h469 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := propLogic121 (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) h470 fact263 fact195 fact178
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube)) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube))) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(PreconnectedSpace (sp8)) :=
  have _h476 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h477 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : ((PreconnectedSpace (sp8)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : CompactSpace (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (CompactSpace (sp8)) ↔ (CompactSpace Circle) ∧ (CompactSpace TopologyByExample.LexicographicHilbertCube))) fact181 fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : T2Space (sp8) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)) : (T2Space (sp8)) ↔ (T2Space Circle) ∧ (T2Space TopologyByExample.LexicographicHilbertCube))) fact183 fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (SecondCountableTopology TopologyByExample.FranklinRajagopalan)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(SecondCountableTopology (sp6)) :=
  have _h489 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(Finite (sp6)) :=
  propLogic1 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(Countable (sp6)) :=
  have _h493 : Nonempty (ℕ → Bool) := inferInstance
  have _h494 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (Countable (sp6)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.CompactFranklinRajagopalan))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum))) fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic79 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp6) ≤ Cardinal.continuum)) fact279 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : Finite Bool :=
  have h507 : Finite Bool := inferInstance
  let : Finite Bool := h507
  (by
    let X := Bool
    let h_finite := h507
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan)))) fact287 fact288 fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic79 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact286 fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : ((PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) → (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)))) fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h519 : Nonempty (ℕ → Bool) := inferInstance
  have _h520 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic79 (TopologicalSpace.SeparableSpace (sp6)) (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologicalSpace.SeparableSpace (sp6))) fact297 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)) : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact304 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) fact302 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(FirstCountableTopology (sp6)) :=
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h545 : Nonempty (ℕ → Bool) := inferInstance
  have _h546 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace (ℕ → Bool))) ∧ ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic1 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(SequentialSpace (sp6)) :=
  have _h552 : Nonempty (ℕ → Bool) := inferInstance
  have _h553 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SequentialSpace (sp6)) → (SequentialSpace (ℕ → Bool))) ∧ ((SequentialSpace (sp6)) → (SequentialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h556 : Nonempty (ℕ → Bool) := inferInstance
  have _h557 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)))) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : SeqCompactSpace Bool :=
  propLogic35 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact316 fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : SeqCompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan)) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : SeqCompactSpace (sp6) :=
  propLogic79 (SeqCompactSpace (sp6)) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : SeqCompactSpace (sp6))) fact319 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact319 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h576 : Nonempty (ℕ → Bool) := inferInstance
  have _h577 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan)))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : T2Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)) : ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan)))) fact288 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : T2Space (sp6) :=
  propLogic79 (T2Space (sp6)) (T2Space TopologyByExample.CompactFranklinRajagopalan) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : T2Space (sp6))) fact328 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact330 fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h593 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact304 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) → (ParacompactSpace TopologyByExample.FranklinRajagopalan)))) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h600 : Nonempty (ℕ → Bool) := inferInstance
  have _h601 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan)))) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : T1Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : FirstCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(Subsingleton Bool) :=
  have h614 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h614
  (by
    let X := Bool
    let h_nontrivial := h614
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((T1Space TopologyByExample.CompactFranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.CompactFranklinRajagopalan)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) ∨ (DiscreteTopology (ℕ → Bool))))) fact293 fact337 fact339 fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h620 : Nonempty (ℕ → Bool) := inferInstance
  have _h621 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan)))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h626 : Nonempty (ℕ → Bool) := inferInstance
  have _h627 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan)) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic19 (T2Space TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan)) fact288 fact350 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact351 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ZeroDimensionalSpace (sp6) :=
  propLogic79 (ZeroDimensionalSpace (sp6)) (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ZeroDimensionalSpace (sp6))) fact348 fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic20 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact319 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic21 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact328 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h646 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected (ℕ → Bool))))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic22 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact358 fact328 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h655 : Nonempty (ℕ → Bool) := inferInstance
  have _h656 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan)))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h662 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h661 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic1 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) h662 fact309
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h663 : Nonempty (ℕ → Bool) := inferInstance
  have _h664 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic149 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder)))) fact361 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan))) fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic1 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (Countable TopologyByExample.CompactFranklinRajagopalan) ↔ (Countable TopologyByExample.FranklinRajagopalan))) fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic33 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : Countable TopologyByExample.CompactFranklinRajagopalan)) fact365 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h675 : Nonempty (ℕ → Bool) := inferInstance
  have _h676 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan))) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan)) fact371 fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h685 : Nonempty (ℕ → Bool) := inferInstance
  have _h686 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)) fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) : FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h693 : Nonempty (ℕ → Bool) := inferInstance
  have _h694 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(PreconnectedSpace Bool) :=
  propLogic93 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact325 fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(PreconnectedSpace (sp6)) :=
  have _h701 : Nonempty (ℕ → Bool) := inferInstance
  have _h702 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (PreconnectedSpace (sp6)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : CompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : CompactSpace (sp6) :=
  propLogic79 (CompactSpace (sp6)) (CompactSpace TopologyByExample.CompactFranklinRajagopalan) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : CompactSpace (sp6))) fact380 fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(Finite (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Finite (sp7)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (OnePoint TopologyByExample.RationalSequence)))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : T1Space TopologyByExample.RationalSequence :=
  propLogic3 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)) : T1Space TopologyByExample.RationalSequence)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)) : (T1Space (OnePoint TopologyByExample.RationalSequence)) ↔ (T1Space TopologyByExample.RationalSequence))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : T1Space (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T1Space (sp7)) ↔ (T1Space (ℕ → Bool)) ∧ (T1Space (OnePoint TopologyByExample.RationalSequence)))) fact337 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h720 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h719 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h720 fact387
    exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : NormalSpace (ℕ → Bool) :=
  propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (NormalSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)) : NormalSpace (ℕ → Bool))) fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)) : ((T1Space TopologyByExample.RationalSequence) → (NormalSpace (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T1Space TopologyByExample.RationalSequence) → (NormalSpace (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (NormalSpace (OnePoint TopologyByExample.RationalSequence))))) fact383 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : NormalSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (NormalSpace (sp7)) ↔ (NormalSpace (ℕ → Bool)) ∧ (NormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact389 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic144 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence))) fact393 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (PerfectlyNormalSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence)) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (PerfectlyNormalSpace TopologyByExample.RationalSequence)))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (PerfectlyNormalSpace (sp7)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(Countable (sp7)) :=
  propLogic162 (Countable (sp7)) (NormalSpace (sp7)) (PerfectlyNormalSpace (sp7)) (T1Space (sp7)) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp7)) : PerfectlyNormalSpace (sp7))) fact386 fact392 fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1) : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum)) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) : (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic95 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum))) fact279 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic9 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)) : RegularSpace TopologyByExample.RationalSequence)) fact383 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic11 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)) fact393 fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence))) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)))) fact390 fact383 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)))) fact286 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)) : FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)))) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact297 fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)) : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)) : (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact413 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(FirstCountableTopology (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FirstCountableTopology (sp7)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)))) fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic4 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)) : FrechetUrysohnSpace (ℕ → Bool))) fact339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : FrechetUrysohnSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FrechetUrysohnSpace (sp7)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))) fact418 fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : SequentialSpace (ℕ → Bool) :=
  propLogic4 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)) : SequentialSpace (ℕ → Bool))) fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.RationalSequence)) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : SequentialSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SequentialSpace (sp7)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))) fact421 fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : SecondCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CountablyTightSpace (sp7)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))) fact426 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h788 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h787 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic4 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h788 fact387
    exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : TopologyByExample.RadialSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.RadialSpace (sp7)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)))) fact429 fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : SeqCompactSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SeqCompactSpace (sp7)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact319 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence))))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)) : ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space (OnePoint TopologyByExample.RationalSequence))))) fact383 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)) : ¬(SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact436 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (sp7)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))))) fact435 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (ParacompactSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence)) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) → (ParacompactSpace TopologyByExample.RationalSequence)))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilyParacompactSpace (sp7)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic144 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(NormalSpace TopologyByExample.RationalSequence))) fact393 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)) : ((CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (NormalSpace TopologyByExample.RationalSequence)))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompletelyNormalSpace (sp7)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilySeparableSpace (sp7)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace TopologyByExample.RationalSequence)) fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic19 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)) : ZeroDimensionalSpace TopologyByExample.RationalSequence)) fact383 fact449 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)) : ((ZeroDimensionalSpace TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence))))) fact450 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ZeroDimensionalSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ZeroDimensionalSpace (sp7)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)))) fact348 fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ExtremallyDisconnected (sp7)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence)))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.FSpace (sp7)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence)))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint TopologyByExample.RationalSequence)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h836 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h835 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) h836 fact443
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)))) fact380 fact455 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence))) fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic31 (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum))) fact400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic0 (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (Countable TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) : Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum)) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(Countable (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)) : (Countable (OnePoint TopologyByExample.RationalSequence)) ↔ (Countable TopologyByExample.RationalSequence))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 (Countable (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (OnePoint TopologyByExample.RationalSequence)) : Countable (OnePoint TopologyByExample.RationalSequence))) fact459 fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)))) fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) fact415 fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) fact411 fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Bool)) : TopologyByExample.ScatteredSpace Bool)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : T0Space Bool :=
  propLogic4 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (Bool)) : T0Space Bool)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : TotallySeparatedSpace Bool :=
  propLogic26 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)) : TotallySeparatedSpace Bool)) fact347 fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : TotallyDisconnectedSpace Bool :=
  propLogic3 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)) : TotallyDisconnectedSpace Bool)) fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (Bool)) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))) fact472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence))) fact459 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : TotallyDisconnectedSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TotallyDisconnectedSpace (sp7)) ↔ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)))) fact473 fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(DiscreteTopology (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (DiscreteTopology (sp7)) ↔ (DiscreteTopology (ℕ → Bool)) ∧ (DiscreteTopology (OnePoint TopologyByExample.RationalSequence)))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(PreconnectedSpace (sp7)) :=
  propLogic21 (PreconnectedSpace (sp7)) (DiscreteTopology (sp7)) (TotallyDisconnectedSpace (sp7)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)) : DiscreteTopology (sp7))) fact475 fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : CompactSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompactSpace (sp7)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact380 fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : T2Space (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T2Space (sp7)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (OnePoint TopologyByExample.RationalSequence)))) fact328 fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic33 (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact480 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(Finite (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp4)) ↔ (Finite TopologyByExample.FranklinCompact.Space) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne))) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(Countable (sp4)) :=
  propLogic1 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic95 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact489 fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic7 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact492 fact480 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h902 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h901 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h902 fact495
    exact h901
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact496 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic7 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne))) fact494 fact498 fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact493 fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact492 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic1 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(FirstCountableTopology (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.FranklinCompact.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(SequentialSpace (sp4)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)))) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact514 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact512 fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h932 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h923 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic51 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h932 fact511 fact517
  exact h923
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact521 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact492 fact480 fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : SeqCompactSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact525 fact527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic12 (Finite TopologyByExample.FranklinCompact.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)) fact525 fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic14 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact531 fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact480 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact524 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) : ParacompactSpace TopologyByExample.FranklinCompact.Space)) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space)) fact545 fact480 fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic35 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact542 fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic19 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact496 fact547 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact548 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ZeroDimensionalSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact546 fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic42 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) fact492 fact480 fact482 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h994 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h993 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) h994 fact534
  exact h993
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((CompactSpace TopologyByExample.FranklinCompact.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FranklinCompact.Space) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))) fact492 fact494 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact559 fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(PreconnectedSpace (sp4)) :=
  have _h1009 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  have _h1010 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : CompactSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.FranklinCompact.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact492 fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : T2Space (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp4)) ↔ (T2Space TopologyByExample.FranklinCompact.Space) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact480 fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(Finite (sp9)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Finite (sp9)) ↔ (Finite (ℕ → Bool)) ∧ (Finite TopologyByExample.FortTwoToC.Space))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.SeparableSpace (sp9)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(Countable (sp9)) :=
  propLogic1 (Countable (sp9)) (TopologicalSpace.SeparableSpace (sp9)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp9)) : TopologicalSpace.SeparableSpace (sp9))) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(Cardinal.mk (sp9) ≤ Cardinal.continuum) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp9) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : ¬(TopologyByExample.WeightAtMostContinuum (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp9)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp9)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(FirstCountableTopology (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (FirstCountableTopology (sp9)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology TopologyByExample.FortTwoToC.Space))) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : FrechetUrysohnSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (FrechetUrysohnSpace (sp9)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space))) fact418 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : SequentialSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (SequentialSpace (sp9)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space))) fact421 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CountablyTightSpace (sp9)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space))) fact426 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : TopologyByExample.RadialSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.RadialSpace (sp9)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space))) fact429 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : SeqCompactSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (sp9)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact319 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp9)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat (sp9)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)))) fact435 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PerfectlyNormalSpace (sp9)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-metrizable» (X := (Bool)) : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)) : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) fact583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp9)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space))) fact584 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : CompletelyNormalSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (CompletelyNormalSpace (sp9)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact388 fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp9)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ScatteredSpace (sp9)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ZeroDimensionalSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (ZeroDimensionalSpace (sp9)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space))) fact348 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (ExtremallyDisconnected (sp9)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space))) fact355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.FSpace (sp9)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact380 fact94 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp9)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic34 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact316 fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.EberleinCompactSpace (sp9)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space))) fact595 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (sp9)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact598 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(PreconnectedSpace (sp9)) :=
  have _h1083 : Nonempty (ℕ → Bool) := inferInstance
  have _h1084 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PreconnectedSpace (sp9)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : CompactSpace (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (CompactSpace (sp9)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space))) fact380 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : T2Space (sp9) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (T2Space (sp9)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space TopologyByExample.FortTwoToC.Space))) fact328 fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h1099 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space)) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1104 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space)) fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(SecondCountableTopology (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (SecondCountableTopology TopologyByExample.Helly.Space) → (SecondCountableTopology (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.Helly.Space)))) fact607 fact610 fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(Finite (sp1)) :=
  propLogic1 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact617 fact605 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact605 fact616 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(Countable (sp1)) :=
  propLogic1 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) → (Cardinal.mk (sp1) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (Cardinal.mk (sp1) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (Cardinal.mk (sp1) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)))) fact607 fact610 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) → (TopologyByExample.WeightAtMostContinuum (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.WeightAtMostContinuum (sp1)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.WeightAtMostContinuum (sp1)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)))) fact607 fact610 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact617 fact605 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact617 fact605 fact615 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact607 fact610 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(FirstCountableTopology (sp1)) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.Helly.Space) → (FirstCountableTopology (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.Helly.Space)))) fact607 fact610 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : FrechetUrysohnSpace (sp1) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FrechetUrysohnSpace TopologyByExample.Helly.Space) → (FrechetUrysohnSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FrechetUrysohnSpace (sp1)) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (FrechetUrysohnSpace (sp1)) → (FrechetUrysohnSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact615 fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : SequentialSpace (sp1) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SequentialSpace TopologyByExample.Helly.Space) → (SequentialSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact633 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact636 fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : TopologyByExample.RadialSpace (sp1) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) → (TopologyByExample.RadialSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact616 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact633 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact634 fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : SeqCompactSpace (sp1) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SeqCompactSpace TopologyByExample.Helly.Space) → (SeqCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SeqCompactSpace (sp1)) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (SeqCompactSpace (sp1)) → (SeqCompactSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact642 fact645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact617 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic16 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact633 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact606 fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic165 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact607 fact610 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact652 fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic14 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic166 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)))) fact607 fact610 fact654 fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact641 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PerfectlyNormalSpace TopologyByExample.Helly.Space) → (PerfectlyNormalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact608 fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyParacompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompletelyNormalSpace TopologyByExample.Helly.Space) → (CompletelyNormalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompletelyNormalSpace (sp1)) → (CompletelyNormalSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact668 fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic41 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact667 fact605 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) → (TopologyByExample.ScatteredSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ScatteredSpace (sp1)) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.ScatteredSpace (sp1)) → (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (ZeroDimensionalSpace TopologyByExample.Helly.Space) → (ZeroDimensionalSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (ZeroDimensionalSpace (sp1)) → (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (ZeroDimensionalSpace (sp1)) → (ZeroDimensionalSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : T2Space (sp1) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space) → (T2Space TopologyByExample.Helly.Space) → (T2Space (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (T2Space (sp1)) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (T2Space (sp1)) → (T2Space TopologyByExample.Helly.Space)))) fact607 fact610 fact605 fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact668 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TotallySeparatedSpace TopologyByExample.Helly.Space) → (TotallySeparatedSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TotallySeparatedSpace (sp1)) → (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TotallySeparatedSpace (sp1)) → (TotallySeparatedSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic71 (ExtremallyDisconnected (sp1)) (T2Space (sp1)) (TotallySeparatedSpace (sp1)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)) : TotallySeparatedSpace (sp1))) fact674 fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic42 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) fact617 fact605 fact647 fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic168 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1231 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h1230 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h1231 fact664
  exact h1230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic0 (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp1)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp1)) : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact684 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.EberleinCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.EberleinCompactSpace (sp1)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.EberleinCompactSpace (sp1)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact683 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.CorsonCompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CorsonCompactSpace (sp1)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (TopologyByExample.CorsonCompactSpace (sp1)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : PreconnectedSpace (sp1) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace TopologyByExample.Helly.Space) → (PreconnectedSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PreconnectedSpace (sp1)) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (PreconnectedSpace (sp1)) → (PreconnectedSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact668 fact693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : CompactSpace (sp1) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.Helly.Space) → (CompactSpace (sp1))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompactSpace (sp1)) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) → (CompactSpace (sp1)) → (CompactSpace TopologyByExample.Helly.Space)))) fact607 fact610 fact617 fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic3 (T1Space TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)) : T1Space TopologyByExample.LexicographicSquare)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  have _h1261 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) (T1Space TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare)) fact696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : ¬(SecondCountableTopology (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (SecondCountableTopology TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp0)) → (SecondCountableTopology TopologyByExample.LexicographicSquare)))) fact607 fact697 fact612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : ¬(Finite (sp0)) :=
  propLogic1 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)))) fact607 fact697 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)))) fact607 fact697 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact607 fact697 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(FirstCountableTopology (sp0)) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp0)) → (FirstCountableTopology TopologyByExample.LexicographicSquare)))) fact607 fact697 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : FrechetUrysohnSpace (sp0) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact615 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : SequentialSpace (sp0) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SequentialSpace TopologyByExample.LexicographicSquare) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace (sp0)) → (SequentialSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact633 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact636 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : TopologyByExample.RadialSpace (sp0) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact616 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : SeqCompactSpace (sp0) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SeqCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp0)) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp0)) → (SeqCompactSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact642 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic165 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare)))) fact607 fact697 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic166 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)))) fact607 fact697 fact654 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact652 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : CompletelyNormalSpace (sp0) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact653 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : T2Space (sp0) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space) → (T2Space TopologyByExample.LexicographicSquare) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space (sp0)) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space (sp0)) → (T2Space TopologyByExample.LexicographicSquare)))) fact607 fact697 fact605 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TotallySeparatedSpace TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic71 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact720 fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic168 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1314 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h1313 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h1314 fact709 fact706
  exact h1313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : PreconnectedSpace (sp0) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp0)) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp0)) → (PreconnectedSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact668 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : CompactSpace (sp0) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.LexicographicSquare) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace (sp0)) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace (sp0)) → (CompactSpace TopologyByExample.LexicographicSquare)))) fact607 fact697 fact617 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic3 (T1Space TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)) : T1Space TopologyByExample.CompactUncountableStar)) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h1330 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) (T1Space TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar)) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic0 (FirstCountableTopology TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)) : FirstCountableTopology TopologyByExample.CompactUncountableStar)) fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : ¬(SecondCountableTopology (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology TopologyByExample.CompactUncountableStar) → (SecondCountableTopology TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.LexicographicSquare)))) fact732 fact697 fact734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : ¬(Finite (sp2)) :=
  propLogic1 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) : ∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp2)) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.SeparableSpace (sp2)) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(Countable (sp2)) :=
  propLogic1 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) → (Cardinal.mk (sp2) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk (sp2) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (Cardinal.mk (sp2) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)))) fact732 fact697 fact741 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic7 (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar)) fact743 fact730 fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic7 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact122 fact145 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp2)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.WeightAtMostContinuum (sp2)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)))) fact732 fact697 fact744 fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) : PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact732 fact697 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(FirstCountableTopology (sp2)) :=
  propLogic163 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.LexicographicSquare)))) fact732 fact697 fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic141 (CompactSpace TopologyByExample.CompactUncountableStar) (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar)) fact743 fact730 fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : FrechetUrysohnSpace (sp2) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) → (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp2)) → (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (FrechetUrysohnSpace (sp2)) → (FrechetUrysohnSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact753 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)) : SequentialSpace TopologyByExample.CompactUncountableStar)) fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : SequentialSpace (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace TopologyByExample.CompactUncountableStar) → (SequentialSpace TopologyByExample.LexicographicSquare) → (SequentialSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact755 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar)) fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact757 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar)) fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : TopologyByExample.RadialSpace (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact759 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (CompactSpace TopologyByExample.CompactUncountableStar) (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)) : CountablyCompactSpace TopologyByExample.CompactUncountableStar)) fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (SeqCompactSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) : SeqCompactSpace TopologyByExample.CompactUncountableStar)) fact755 fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : SeqCompactSpace (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.CompactUncountableStar) → (SeqCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp2)) → (SeqCompactSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (SeqCompactSpace (sp2)) → (SeqCompactSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact762 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic1 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)) : TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) :=
  propLogic16 (DiscreteTopology TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)) : DiscreteTopology TopologyByExample.CompactUncountableStar)) fact755 fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (T1Space TopologyByExample.CompactUncountableStar) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar)) fact731 fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic165 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare)))) fact732 fact697 fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) : ¬(CompletelyNormalSpace TopologyByExample.CompactUncountableStar))) fact768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic166 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)))) fact732 fact697 fact769 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) → (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact752 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : CompletelyNormalSpace (sp2) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp2)) → (CompletelyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompletelyNormalSpace (sp2)) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact768 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic16 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)) : DiscreteTopology TopologyByExample.CompactUncountableStar)) fact776 fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp2)) → (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.ScatteredSpace (sp2)) → (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)) : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar)) fact776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)) : LocallyConnectedSpace TopologyByExample.CompactUncountableStar)) fact779
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) : PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) fact780 fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) → (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp2)) → (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (ZeroDimensionalSpace (sp2)) → (ZeroDimensionalSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : T2Space (sp2) :=
  propLogic98 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space TopologyByExample.CompactUncountableStar) → (T2Space TopologyByExample.LexicographicSquare) → (T2Space (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space (sp2)) → (T2Space TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (T2Space (sp2)) → (T2Space TopologyByExample.LexicographicSquare)))) fact732 fact697 fact730 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar)) fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)) : PreconnectedSpace TopologyByExample.CompactUncountableStar)) fact785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (DiscreteTopology TopologyByExample.CompactUncountableStar) (TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)) : DiscreteTopology TopologyByExample.CompactUncountableStar)) fact786 fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) (TotallySeparatedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)) : TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar)) fact787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace TopologyByExample.CompactUncountableStar) → (TotallySeparatedSpace TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp2)) → (TotallySeparatedSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TotallySeparatedSpace (sp2)) → (TotallySeparatedSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic71 (ExtremallyDisconnected (sp2)) (T2Space (sp2)) (TotallySeparatedSpace (sp2)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)) : TotallySeparatedSpace (sp2))) fact783 fact789
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic1 (Finite TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar)) : SecondCountableTopology TopologyByExample.CompactUncountableStar)) fact734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic42 (CompactSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) (Finite TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)) fact743 fact730 fact791 fact769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic168 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h1435 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h1434 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) h1435 fact758 fact751
  exact h1434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic0 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp2)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp2)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.EberleinCompactSpace (sp2)) → (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic167 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) → (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp2)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (TopologyByExample.CorsonCompactSpace (sp2)) → (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : PreconnectedSpace (sp2) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.CompactUncountableStar) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp2)) → (PreconnectedSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (PreconnectedSpace (sp2)) → (PreconnectedSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact786 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : CompactSpace (sp2) :=
  propLogic164 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.CompactUncountableStar) → (CompactSpace TopologyByExample.LexicographicSquare) → (CompactSpace (sp2))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace (sp2)) → (CompactSpace TopologyByExample.CompactUncountableStar)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) → (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) → (CompactSpace (sp2)) → (CompactSpace TopologyByExample.LexicographicSquare)))) fact732 fact697 fact743 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) fact801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic0 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum)) fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic4 (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : T2Space TopologyByExample.TychonoffCubeTwoToC.Space)) fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic9 (RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact811 fact813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic24 (RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) fact814 fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) fact812 fact811 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) fact812 fact811 fact816 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) fact812 fact811 fact816 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space))) fact803 fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space)) fact810 fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact811 fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic97 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact812 fact811 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) fact801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) (IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space)) fact827 fact828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : Finite TopologyByExample.TychonoffCubeTwoToC.Space)) fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic21 (PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) (Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space)) fact811 fact830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) (ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) (PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact827 fact831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic34 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact812 fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space))) fact834 fact811 fact823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h1511 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h1510 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) h1511 fact807
  exact h1510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact816 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) fact818
-- 0001000000011100010000000000: sum(lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact6, fact13, fact14, fact18, fact22, fact12, fact24, fact25, fact28, fact29, fact31, fact35, fact42, fact46, fact52, fact54, fact56, fact57, fact59, fact63, fact66, fact69, fact74, fact75, fact77, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (145416 : Nat).testBit i.val) :=
  Core.mk_realises 145416 (dec_false fact6) (dec_false fact13) (dec_false fact14) (dec_true fact18) (dec_false fact22) (dec_false fact12) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_true fact35) (dec_true fact42) (dec_true fact46) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_true fact57) (dec_false fact59) (dec_false fact63) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact75) (dec_false fact77) (dec_false fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact83, fact84⟩, realises22⟩
-- 0000000011111100110000000000: sum(fort-two-to-c, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact88, fact98, fact99, fact100, fact103, fact97, fact107, fact108, fact111, fact114, fact117, fact119, fact125, fact127, fact134, fact137, fact139, fact141, fact143, fact152, fact153, fact156, fact161, fact163, fact165, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212736 : Nat).testBit i.val) :=
  Core.mk_realises 212736 (dec_false fact88) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact103) (dec_false fact97) (dec_false fact107) (dec_false fact108) (dec_true fact111) (dec_true fact114) (dec_true fact117) (dec_true fact119) (dec_true fact125) (dec_true fact127) (dec_false fact134) (dec_false fact137) (dec_true fact139) (dec_true fact141) (dec_false fact143) (dec_false fact152) (dec_false fact153) (dec_false fact156) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact173, fact174⟩, realises24⟩
-- 0011000111111100110000000000: sum(circle, lexicographic-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨fact176, fact180, fact188, fact198, fact201, fact179, fact202, fact204, fact207, fact210, fact214, fact217, fact221, fact224, fact229, fact234, fact237, fact239, fact241, fact245, fact248, fact255, fact260, fact261, fact262, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false fact176) (dec_false fact180) (dec_true fact188) (dec_true fact198) (dec_false fact201) (dec_false fact179) (dec_false fact202) (dec_true fact204) (dec_true fact207) (dec_true fact210) (dec_true fact214) (dec_true fact217) (dec_true fact221) (dec_true fact224) (dec_false fact229) (dec_false fact234) (dec_true fact237) (dec_true fact239) (dec_false fact241) (dec_false fact245) (dec_false fact248) (dec_false fact255) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact269, fact270⟩, realises26⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact275, fact277, fact282, fact291, fact295, fact300, fact301, fact308, fact311, fact314, fact315, fact310, fact321, fact324, fact331, fact332, fact335, fact342, fact344, fact346, fact353, fact356, fact360, fact363, fact369, fact373, fact376, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact275) (dec_false fact277) (dec_true fact282) (dec_true fact291) (dec_false fact295) (dec_true fact300) (dec_true fact301) (dec_false fact308) (dec_false fact311) (dec_false fact314) (dec_false fact315) (dec_false fact310) (dec_true fact321) (dec_true fact324) (dec_false fact331) (dec_false fact332) (dec_false fact335) (dec_false fact342) (dec_false fact344) (dec_false fact346) (dec_true fact353) (dec_false fact356) (dec_false fact360) (dec_false fact363) (dec_false fact369) (dec_false fact373) (dec_false fact376) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact381, fact330⟩, realises31⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact382, fact399, fact403, fact407, fact410, fact412, fact416, fact417, fact420, fact423, fact428, fact431, fact433, fact434, fact438, fact398, fact441, fact444, fact446, fact447, fact452, fact453, fact454, fact457, fact464, fact466, fact468, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact382) (dec_false fact399) (dec_true fact403) (dec_true fact407) (dec_false fact410) (dec_true fact412) (dec_true fact416) (dec_false fact417) (dec_true fact420) (dec_true fact423) (dec_true fact428) (dec_true fact431) (dec_true fact433) (dec_true fact434) (dec_false fact438) (dec_false fact398) (dec_false fact441) (dec_false fact444) (dec_false fact446) (dec_false fact447) (dec_true fact452) (dec_false fact453) (dec_false fact454) (dec_false fact457) (dec_false fact464) (dec_false fact466) (dec_false fact468) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact478, fact479⟩, realises39⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact483, fact488, fact491, fact500, fact502, fact487, fact504, fact507, fact508, fact510, fact519, fact523, fact528, fact530, fact533, fact536, fact538, fact539, fact541, fact544, fact550, fact553, fact554, fact556, fact557, fact561, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact483) (dec_false fact488) (dec_true fact491) (dec_true fact500) (dec_false fact502) (dec_false fact487) (dec_false fact504) (dec_false fact507) (dec_false fact508) (dec_false fact510) (dec_false fact519) (dec_false fact523) (dec_true fact528) (dec_true fact530) (dec_false fact533) (dec_false fact536) (dec_false fact538) (dec_false fact539) (dec_false fact541) (dec_true fact544) (dec_true fact550) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_false fact557) (dec_false fact561) (dec_false fact563) (dec_false fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact565, fact566⟩, realises57⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact567, fact569, fact570, fact571, fact572, fact568, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact596, fact599, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact567) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact568) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_true fact578) (dec_true fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_true fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact596) (dec_true fact599) (dec_false fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact601, fact602⟩, realises107⟩
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact614, fact621, fact622, fact623, fact626, fact620, fact628, fact629, fact632, fact635, fact638, fact640, fact646, fact651, fact658, fact660, fact663, fact664, fact666, fact672, fact673, fact678, fact680, fact681, fact682, fact688, fact690, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact614) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact626) (dec_false fact620) (dec_false fact628) (dec_false fact629) (dec_true fact632) (dec_true fact635) (dec_true fact638) (dec_true fact640) (dec_true fact646) (dec_true fact651) (dec_false fact658) (dec_false fact660) (dec_false fact663) (dec_false fact664) (dec_false fact666) (dec_false fact672) (dec_false fact673) (dec_false fact678) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact688) (dec_false fact690) (dec_true fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact695, fact674⟩, realises128⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact699, fact701, fact702, fact703, fact704, fact700, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact722, fact723, fact724, fact725, fact726, fact727, fact728⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact699) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact700) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact729, fact720⟩, realises141⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨fact736, fact740, fact742, fact746, fact749, fact739, fact750, fact751, fact754, fact756, fact758, fact760, fact763, fact767, fact770, fact771, fact772, fact773, fact775, fact778, fact782, fact790, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false fact736) (dec_false fact740) (dec_true fact742) (dec_true fact746) (dec_false fact749) (dec_false fact739) (dec_false fact750) (dec_false fact751) (dec_true fact754) (dec_true fact756) (dec_true fact758) (dec_true fact760) (dec_true fact763) (dec_true fact767) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_true fact773) (dec_false fact775) (dec_false fact778) (dec_false fact782) (dec_false fact790) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact799, fact783⟩, realises142⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact802, fact806, fact804, fact800, fact809, fact815, fact816, fact817, fact818, fact820, fact819, fact821, fact822, fact823, fact803, fact808, fact824, fact807, fact825, fact826, fact829, fact832, fact835, fact836, fact810, fact837, fact838, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact802) (dec_false fact806) (dec_false fact804) (dec_false fact800) (dec_false fact809) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact820) (dec_false fact819) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact803) (dec_false fact808) (dec_false fact824) (dec_false fact807) (dec_false fact825) (dec_false fact826) (dec_false fact829) (dec_false fact832) (dec_false fact835) (dec_false fact836) (dec_true fact810) (dec_false fact837) (dec_false fact838) (dec_true fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact812, fact811⟩, realises151⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
