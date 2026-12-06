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
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp9 := (ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (SecondCountableTopology TopologyByExample.FranklinRajagopalan)))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(SecondCountableTopology (sp2)) :=
  have _h7 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp2)) :=
  propLogic1 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)) : T2Space TopologyByExample.BucketHandle.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h15 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h14 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic24 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) h15 fact8 fact9
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic97 (CompactSpace TopologyByExample.BucketHandle.Space) (Countable TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.BucketHandle.Space)) : ∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) fact5 fact7 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(Countable (sp2)) :=
  have _h17 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h18 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (Countable (sp2)) ↔ (Countable TopologyByExample.BucketHandle.Space) ∧ (Countable TopologyByExample.CompactFranklinRajagopalan))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic3 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (SecondCountableTopology TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)) : FirstCountableTopology TopologyByExample.BucketHandle.Space)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BucketHandle.Space) (FirstCountableTopology TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)) : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum)) fact5 fact7 fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic9 (Cardinal.mk (sp2) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp2) ≤ Cardinal.continuum)) fact15 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan)))) fact20 fact21 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic9 (TopologyByExample.WeightAtMostContinuum (sp2)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.WeightAtMostContinuum (sp2))) fact19 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : ((PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) → (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h39 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h40 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic9 (TopologicalSpace.SeparableSpace (sp2)) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologicalSpace.SeparableSpace (sp2))) fact29 fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact36 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) fact34 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(FirstCountableTopology (sp2)) :=
  have _h59 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h63 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h64 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic54 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic1 (FrechetUrysohnSpace (sp2)) (TopologyByExample.RadialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)) : TopologyByExample.RadialSpace (sp2))) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(SequentialSpace (sp2)) :=
  have _h70 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h71 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic54 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.BucketHandle.Space)) ∧ ((SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  have _h74 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h75 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic54 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)) : SequentialSpace TopologyByExample.BucketHandle.Space)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (CompactSpace TopologyByExample.BucketHandle.Space) (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)) : CountablyCompactSpace TopologyByExample.BucketHandle.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) : SeqCompactSpace TopologyByExample.BucketHandle.Space)) fact49 fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan)) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : SeqCompactSpace (sp2) :=
  propLogic9 (SeqCompactSpace (sp2)) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : SeqCompactSpace (sp2))) fact51 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic3 (T1Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)) : T1Space TopologyByExample.BucketHandle.Space)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic1 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space)) fact54 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h96 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h97 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic13 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan)))) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)) : ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan)))) fact21 fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : T2Space (sp2) :=
  propLogic9 (T2Space (sp2)) (T2Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : T2Space (sp2))) fact7 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp2)) (SeqCompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)) : ¬(SeqCompactSpace (sp2)))) fact60 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h106 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact36 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) → (ParacompactSpace TopologyByExample.FranklinRajagopalan)))) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h113 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h114 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic54 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan)))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.BucketHandle.Space) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((T1Space TopologyByExample.CompactFranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.BucketHandle.Space) ∨ (DiscreteTopology TopologyByExample.CompactFranklinRajagopalan)) ∧ ((T1Space TopologyByExample.BucketHandle.Space) → (FirstCountableTopology TopologyByExample.BucketHandle.Space) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) ∨ (DiscreteTopology TopologyByExample.BucketHandle.Space)))) fact26 fact54 fact14 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h123 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h124 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic54 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan)))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic1 (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic71 (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact54 fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h131 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h132 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (IndiscreteTopology TopologyByExample.BucketHandle.Space) (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)) : IndiscreteTopology TopologyByExample.BucketHandle.Space)) fact8 fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h139 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h140 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic1 (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (ExtremallyDisconnected TopologyByExample.BucketHandle.Space) (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)) : PreirreducibleSpace TopologyByExample.BucketHandle.Space)) fact8 fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h147 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((ExtremallyDisconnected (sp2)) → (ExtremallyDisconnected TopologyByExample.BucketHandle.Space)))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)) : RegularSpace TopologyByExample.BucketHandle.Space)) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 (CompactSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic9 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)) : CompletelyRegularSpace TopologyByExample.BucketHandle.Space)) fact80 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space))) fact82 fact7 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h158 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h159 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan)))) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h162 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h163 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic60 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((CompactSpace TopologyByExample.BucketHandle.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder)))) fact5 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic1 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (Countable TopologyByExample.CompactFranklinRajagopalan) ↔ (Countable TopologyByExample.FranklinRajagopalan))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic33 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : Countable TopologyByExample.CompactFranklinRajagopalan)) fact87 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h174 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h175 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan))) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan)) fact93 fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h184 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h185 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) : FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan)) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h192 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h193 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)) : (T1Space TopologyByExample.CompactFranklinRajagopalan) ↔ (T1Space TopologyByExample.FranklinRajagopalan))) fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic35 (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (T1Space TopologyByExample.CompactFranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan)) fact87 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic139 _ _ ((«conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : ((DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) → (CompactSpace TopologyByExample.FranklinRajagopalan)))) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 (PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)) : DiscreteTopology TopologyByExample.CompactFranklinRajagopalan)) fact100 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(PreconnectedSpace (sp2)) :=
  have _h204 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h205 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (PreconnectedSpace (sp2)) ↔ (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : CompactSpace (sp2) :=
  propLogic9 (CompactSpace (sp2)) (CompactSpace TopologyByExample.BucketHandle.Space) (CompactSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : CompactSpace (sp2))) fact5 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic3 (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic33 (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact107 fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(Finite (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (Finite (sp7)) ↔ (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (Finite Bool))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.SeparableSpace Bool))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(Countable (sp7)) :=
  propLogic1 (Countable (sp7)) (TopologicalSpace.SeparableSpace (sp7)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp7)) : TopologicalSpace.SeparableSpace (sp7))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : Finite Bool :=
  have h231 : Finite Bool := inferInstance
  let : Finite Bool := h231
  (by
    let X := Bool
    let h_finite := h231
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.WeightAtMostContinuum Bool))) fact118 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact123 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.MetrizableSpace Bool))) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact123 fact106 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(FirstCountableTopology (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (FirstCountableTopology (sp7)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FirstCountableTopology Bool))) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact115 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic29 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact123 fact106 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (FrechetUrysohnSpace (sp7)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FrechetUrysohnSpace Bool))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact134 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(SequentialSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (SequentialSpace (sp7)) ↔ (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SequentialSpace Bool))) fact135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.CountablyTightSpace (sp7)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CountablyTightSpace Bool))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.RadialSpace (sp7)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.RadialSpace Bool))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(SeqCompactSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (SeqCompactSpace (sp7)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SeqCompactSpace Bool))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic31 (Finite Bool) (TopologyByExample.HasNontrivialConvergentSequence Bool) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool))) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp7)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Bool) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence Bool)))) fact141 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat Bool) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (sp7)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.ContainsBetaNat Bool)))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (PerfectlyNormalSpace (sp7)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (PerfectlyNormalSpace Bool))) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact106 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilyParacompactSpace (sp7)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool))) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (CompletelyNormalSpace (sp7)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompletelyNormalSpace Bool))) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilySeparableSpace (sp7)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilySeparableSpace Bool))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic97 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact123 fact106 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.ScatteredSpace Bool))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact155 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (ZeroDimensionalSpace (sp7)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ZeroDimensionalSpace Bool))) fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (ExtremallyDisconnected (sp7)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ExtremallyDisconnected Bool))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.FSpace (sp7)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.FSpace Bool))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h311 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h310 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) h311 fact145
  exact h310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))) fact123 fact162 fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.DyadicSpace Bool))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact118 fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.EberleinCompactSpace Bool))) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CorsonCompactSpace Bool))) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(PreconnectedSpace (sp7)) :=
  have _h324 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h326 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h326
  have _h325 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h326
    exact (inferInstance))
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((PreconnectedSpace (sp7)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : CompactSpace (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompactSpace Bool))) fact123 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : T2Space (sp7) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (T2Space (sp7)) ↔ (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (T2Space Bool))) fact106 fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(Finite (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Finite (sp3)) ↔ (Finite TopologyByExample.FortTwoToC.Space) ∧ (Finite (OnePoint TopologyByExample.OpenLongRay)))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact185 fact182 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact182 fact184 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(Countable (sp3)) :=
  propLogic1 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact185 fact182 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact185 fact182 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact185 fact182 fact196 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(FirstCountableTopology (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(SequentialSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : TopologyByExample.RadialSpace (sp3) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact184 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : SeqCompactSpace (sp3) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact196 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic12 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact196 fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact213 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h405 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h404 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h405 fact216
    exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h407 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h406 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h407 fact216
    exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic100 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact217 fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact215 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact223 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CompletelyNormalSpace (sp3) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact214 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic16 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact232 fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact239 fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact196 fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact182 fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact248 fact182 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact250 fact182 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h469 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h464 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h469 fact255 fact192
  exact h464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)))) fact185 fact253 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(PreconnectedSpace (sp3)) :=
  have _h484 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h485 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : CompactSpace (sp3) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact185 fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T2Space (sp3) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)))) fact182 fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic148 (Finite TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(Finite (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Finite (sp1)) ↔ (Finite TopologyByExample.LexicographicCubeKappa.Space) ∧ (Finite (OnePoint TopologyByExample.RationalSequence)))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h501 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h500 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h501 fact272
    exact h500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact271 fact273 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(Countable (sp1)) :=
  propLogic1 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum))) fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic9 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)) : RegularSpace TopologyByExample.RationalSequence)) fact281 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic11 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)) fact282 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence))) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)))) fact280 fact281 fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)))) fact279 fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact287 fact271 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)))) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h523 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h522 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic51 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h523 fact272 fact288
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(FirstCountableTopology (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)))) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic66 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact271 fact279 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))) fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(SequentialSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h537 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h536 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic51 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h537 fact272 fact288
  exact h536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence))) fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.RadialSpace (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)))) fact273 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h547 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h544 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h547 fact272 fact303
    exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : SeqCompactSpace (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact304 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence))))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h554 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h553 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h554 fact272
    exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space))) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)) : ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space (OnePoint TopologyByExample.RationalSequence))))) fact281 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)) : ¬(SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact310 fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))))) fact309 fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact303 fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h567 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h566 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic83 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h567 fact287 fact272 fact288
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic144 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(NormalSpace TopologyByExample.RationalSequence))) fact282 fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)) : ((CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (NormalSpace TopologyByExample.RationalSequence)))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace TopologyByExample.RationalSequence)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic19 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)) : ZeroDimensionalSpace TopologyByExample.RationalSequence)) fact281 fact327 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)) : ((ZeroDimensionalSpace TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence))))) fact328 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ZeroDimensionalSpace (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)))) fact325 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space)) fact271 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence)))) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact334 fact271 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence)))) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint TopologyByExample.RationalSequence)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h605 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h604 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) h605 fact319
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic96 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)))) fact287 fact337 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact279 fact274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic3 (T1Space TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : T1Space TopologyByExample.LexicographicCubeKappa.Space)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic3 (T0Space TopologyByExample.LexicographicCubeKappa.Space) (T1Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : T0Space TopologyByExample.LexicographicCubeKappa.Space)) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic26 (T0Space TopologyByExample.LexicographicCubeKappa.Space) (TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space)) fact325 fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) (TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) fact348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence))) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : T1Space TopologyByExample.RationalSequence :=
  propLogic3 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)) : T1Space TopologyByExample.RationalSequence)) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)) : (T1Space (OnePoint TopologyByExample.RationalSequence)) ↔ (T1Space TopologyByExample.RationalSequence))) fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence))) fact351 fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : TotallyDisconnectedSpace (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)))) fact349 fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(DiscreteTopology (sp1)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) ∧ (DiscreteTopology (OnePoint TopologyByExample.RationalSequence)))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(PreconnectedSpace (sp1)) :=
  propLogic21 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TotallyDisconnectedSpace (sp1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)) : DiscreteTopology (sp1))) fact355 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : CompactSpace (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact287 fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : T2Space (sp1) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.LexicographicCubeKappa.Space) ∧ (T2Space (OnePoint TopologyByExample.RationalSequence)))) fact271 fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(SecondCountableTopology (sp4)) :=
  have _h649 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(Finite (sp4)) :=
  propLogic1 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(Countable (sp4)) :=
  have _h655 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h656 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Countable (sp4)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable (OnePoint TopologyByExample.OmegaOne)))) fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h659 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h660 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h663 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h664 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h667 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h668 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h671 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologicalSpace.SeparableSpace (sp4)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h674 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(FirstCountableTopology (sp4)) :=
  have _h677 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((FirstCountableTopology (sp4)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : T2Space TopologyByExample.OmegaOne := by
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
    have h686 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h687 fact373
    exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact377 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact375 fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h694 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h683 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic51 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h694 fact372 fact380
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic80 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.RadialSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.RadialSpace (sp4)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact371 fact381 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic1 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(SequentialSpace (sp4)) :=
  have _h698 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h699 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SequentialSpace (sp4)) → (SequentialSpace TopologyByExample.FortTwoToC.Space)) ∧ ((SequentialSpace (sp4)) → (SequentialSpace (OnePoint TopologyByExample.OmegaOne))))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h702 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h703 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : SeqCompactSpace (sp4) :=
  propLogic79 (SeqCompactSpace (sp4)) (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : SeqCompactSpace (sp4))) fact196 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h710 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h711 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact374 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : T2Space (sp4) :=
  propLogic79 (T2Space (sp4)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : T2Space (sp4))) fact182 fact392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp4)) (SeqCompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)) : ¬(SeqCompactSpace (sp4)))) fact393 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h720 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic20 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact377 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h727 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h728 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (sp4)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp4)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic24 (CompactSpace TopologyByExample.FortTwoToC.Space) (DiscreteTopology TopologyByExample.FortTwoToC.Space) (Finite TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact185 fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology (OnePoint TopologyByExample.OmegaOne))) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)))) fact400 fact371 fact183 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h737 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h738 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic79 (TopologyByExample.ScatteredSpace (sp4)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.ScatteredSpace (sp4))) fact195 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic35 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact404 fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic19 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact374 fact407 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact408 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ZeroDimensionalSpace (sp4) :=
  propLogic79 (ZeroDimensionalSpace (sp4)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ZeroDimensionalSpace (sp4))) fact249 fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h753 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (sp4)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h756 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h757 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic92 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h760 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h761 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic122 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))) fact185 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h764 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h765 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h774 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h775 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h778 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h779 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic78 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact249 fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(PreconnectedSpace (sp4)) :=
  have _h786 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h787 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PreconnectedSpace (sp4)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OmegaOne)))) fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : CompactSpace (sp4) :=
  propLogic79 (CompactSpace (sp4)) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : CompactSpace (sp4))) fact185 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (Finite TopologyByExample.StoneCechUncountable.Space) (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : SecondCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (Countable TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact431 fact432 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) fact431 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)) : Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) fact431 fact432 fact433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic34 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact437 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)) fact438 fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic151 (Finite TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) fact427 fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (SequentialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact441 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic30 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (Finite TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)) fact445 fact431 fact432 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic29 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact431 fact432 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact441 fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) fact432 fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic97 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact431 fact432 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)) : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space)) fact437 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space)) fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic19 (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space)) fact432 fact455 fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h850 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h849 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic24 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) h850 fact441 fact443
  exact h849
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) : FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic93 (PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) : PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space)) fact437 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic97 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (Countable TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) fact287 fact271 fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic0 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum)) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic4 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : RegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact477 fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic4 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : T2Space TopologyByExample.CantorCubeTwoToC.Space)) fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact481 fact482 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact481 fact482 fact480 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact481 fact482 fact480 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space))) fact468 fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (Finite TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space)) fact479 fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact482 fact472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic97 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact481 fact482 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space))) fact476 fact482 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h914 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h913 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) h914 fact472
  exact h913
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) fact480 fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) (IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space)) fact475 fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(SecondCountableTopology (sp9)) :=
  have _h925 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp9)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : ¬(Finite (sp9)) :=
  propLogic1 (Finite (sp9)) (SecondCountableTopology (sp9)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp9)) : SecondCountableTopology (sp9))) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(Countable (sp9)) :=
  have _h929 : Nonempty (ℕ → Bool) := inferInstance
  have _h930 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Countable (sp9)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.FortTwoToC.Space))) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(Cardinal.mk (sp9) ≤ Cardinal.continuum) :=
  have _h933 : Nonempty (ℕ → Bool) := inferInstance
  have _h934 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp9) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(TopologyByExample.WeightAtMostContinuum (sp9)) :=
  have _h937 : Nonempty (ℕ → Bool) := inferInstance
  have _h938 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp9)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  have _h941 : Nonempty (ℕ → Bool) := inferInstance
  have _h942 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp9)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  have _h945 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.SeparableSpace (sp9)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h948 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(FirstCountableTopology (sp9)) :=
  have _h951 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((FirstCountableTopology (sp9)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic34 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact162 fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic79 (TopologyByExample.CorsonCompactSpace (sp9)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace (sp9))) fact512 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : FrechetUrysohnSpace (sp9) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (sp9)) (FrechetUrysohnSpace (sp9)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp9)) : FrechetUrysohnSpace (sp9))) fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : CompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : T2Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : FirstCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : SequentialSpace (sp9) :=
  propLogic145 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (SequentialSpace (sp9))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.FortTwoToC.Space) → (SequentialSpace (sp9))))) fact515 fact516 fact518 fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : SecondCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic146 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp9))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp9))))) fact515 fact516 fact522 fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : TopologyByExample.RadialSpace (sp9) :=
  propLogic4 (FrechetUrysohnSpace (sp9)) (TopologyByExample.RadialSpace (sp9)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp9)) : TopologyByExample.RadialSpace (sp9))) fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : SeqCompactSpace Bool :=
  propLogic35 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact162 fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : SeqCompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : SeqCompactSpace (sp9) :=
  propLogic79 (SeqCompactSpace (sp9)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace (sp9))) fact527 fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact527 fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  have _h996 : Nonempty (ℕ → Bool) := inferInstance
  have _h997 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp9)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : T2Space (sp9) :=
  propLogic79 (T2Space (sp9)) (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp9))) fact516 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp9)) (SeqCompactSpace (sp9)) (T2Space (sp9)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp9)) : ¬(SeqCompactSpace (sp9)))) fact532 fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(PerfectlyNormalSpace (sp9)) :=
  have _h1004 : Nonempty (ℕ → Bool) := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PerfectlyNormalSpace (sp9)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : T1Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(Subsingleton Bool) :=
  have h1014 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1014
  (by
    let X := Bool
    let h_nontrivial := h1014
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(CompletelyNormalSpace (sp9)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((T1Space TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp9)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp9)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology (ℕ → Bool))))) fact224 fact536 fact518 fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic33 (CompletelyNormalSpace (sp9)) (TopologyByExample.HereditarilyParacompactSpace (sp9)) (T2Space (sp9)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp9)) : CompletelyNormalSpace (sp9))) fact532 fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  have _h1019 : Nonempty (ℕ → Bool) := inferInstance
  have _h1020 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp9)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp9)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h1025 : Nonempty (ℕ → Bool) := inferInstance
  have _h1026 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ScatteredSpace (sp9)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ZeroDimensionalSpace (sp9) :=
  propLogic79 (ZeroDimensionalSpace (sp9)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace (sp9))) fact545 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic20 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact527 fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic21 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact516 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(ExtremallyDisconnected (sp9)) :=
  have _h1039 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((ExtremallyDisconnected (sp9)) → (ExtremallyDisconnected (ℕ → Bool))))) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic22 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact551 fact516 fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(TopologyByExample.FSpace (sp9)) :=
  have _h1048 : Nonempty (ℕ → Bool) := inferInstance
  have _h1049 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp9)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp9)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)))) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h1052 : Nonempty (ℕ → Bool) := inferInstance
  have _h1053 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic149 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact185 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  have _h1056 : Nonempty (ℕ → Bool) := inferInstance
  have _h1057 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic78 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp9)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))) fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic79 (TopologyByExample.EberleinCompactSpace (sp9)) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.EberleinCompactSpace (sp9))) fact556 fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(PreconnectedSpace Bool) :=
  propLogic93 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact172 fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic94 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(PreconnectedSpace (sp9)) :=
  have _h1068 : Nonempty (ℕ → Bool) := inferInstance
  have _h1069 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PreconnectedSpace (sp9)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.FortTwoToC.Space))) fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : CompactSpace (sp9) :=
  propLogic79 (CompactSpace (sp9)) (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp9))) fact515 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1077 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1077
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1077
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(SecondCountableTopology (sp5)) :=
  have _h1079 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(Finite (sp5)) :=
  propLogic1 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic31 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum))) fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) (Countable (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum)) fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : ¬(Countable (sp5)) :=
  have _h1087 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1088 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic102 _ _ ((«conditional_rule.product-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (Countable (sp5)) ↔ (Countable (OnePoint (WithDiscreteTopology ℝ))) ∧ (Countable (OnePoint (WithDiscreteTopology ℝ))))) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic104 (Cardinal.mk (sp5) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2) : Cardinal.mk (sp5) ≤ Cardinal.continuum)) fact570 fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic7 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact572 fact573 fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic104 (TopologyByExample.WeightAtMostContinuum (sp5)) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.WeightAtMostContinuum (sp5))) fact574 fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h1103 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1104 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic102 _ _ ((«conditional_rule.product-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact579 fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h1111 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-separable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologicalSpace.SeparableSpace (sp5)) → (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact578 fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h1116 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : ¬(FirstCountableTopology (sp5)) :=
  have _h1119 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((FirstCountableTopology (sp5)) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic104 (TopologyByExample.CorsonCompactSpace (sp5)) (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (sp5))) fact579 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : FrechetUrysohnSpace (sp5) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (sp5)) (FrechetUrysohnSpace (sp5)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)) : FrechetUrysohnSpace (sp5))) fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : SequentialSpace (sp5) :=
  propLogic4 (FrechetUrysohnSpace (sp5)) (SequentialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)) : SequentialSpace (sp5))) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic141 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact572 fact573 fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic105 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp5))))) fact572 fact573 fact591 fact591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : TopologyByExample.RadialSpace (sp5) :=
  propLogic4 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : SeqCompactSpace (sp5) :=
  propLogic104 (SeqCompactSpace (sp5)) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : SeqCompactSpace (sp5))) fact594 fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1143 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1143
  have h1144 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1143
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1144
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1143
    let h_infinite := h1144
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic12 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))) fact594 fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h1146 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1147 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic106 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))))) fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : T2Space (sp5) :=
  propLogic104 (T2Space (sp5)) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : T2Space (sp5))) fact573 fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact599 fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact601 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h1158 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) : T1Space (OnePoint (WithDiscreteTopology ℝ)))) fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1166 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1166
  have h1167 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1166
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1167
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1166
    let h_infinite := h1167
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic31 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic107 _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact602 fact604 fact589 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic33 (CompletelyNormalSpace (sp5)) (TopologyByExample.HereditarilyParacompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)) : CompletelyNormalSpace (sp5))) fact599 fact607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h1174 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1175 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic108 _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic104 (TopologyByExample.ScatteredSpace (sp5)) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (sp5))) fact611 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ZeroDimensionalSpace (sp5) :=
  propLogic104 (ZeroDimensionalSpace (sp5)) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ZeroDimensionalSpace (sp5))) fact613 fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) : Finite (OnePoint (WithDiscreteTopology ℝ)))) fact594 fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)))) fact573 fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h1189 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))))) fact616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)))) fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic22 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))))) fact618 fact573 fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h1196 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1197 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic108 _ _ ((«conditional_rule.product-f-space-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h1201 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h1200 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic142 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h1201 fact572 fact588 fact562
  exact h1200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1202 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1203 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic110 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)))) fact572 fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic24 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact623 fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h1210 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1211 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic102 _ _ ((«conditional_rule.product-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))))) fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic104 (TopologyByExample.EberleinCompactSpace (sp5)) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.EberleinCompactSpace (sp5))) fact578 fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic35 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) fact611 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) fact627 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(PreconnectedSpace (sp5)) :=
  have _h1220 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1221 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic102 _ _ ((«conditional_rule.product-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))))) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : CompactSpace (sp5) :=
  propLogic104 (CompactSpace (sp5)) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : CompactSpace (sp5))) fact572 fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic28 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ContinuumCube) (FirstCountableTopology TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)) : Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) fact631 fact632 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 (FirstCountableTopology TopologyByExample.ContinuumCube) (SecondCountableTopology TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)) : FirstCountableTopology TopologyByExample.ContinuumCube)) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : ¬(SecondCountableTopology (sp6)) :=
  have _h1233 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.ContinuumCube)))) fact636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : ¬(Finite (sp6)) :=
  propLogic1 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic70 (CompactSpace TopologyByExample.ContinuumCube) (Countable TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact631 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(Countable (sp6)) :=
  have _h1239 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1240 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Countable (sp6)) ↔ (Countable TopologyByExample.ContinuumCube) ∧ (Countable TopologyByExample.Helly.Space))) fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  have _h1243 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1244 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk (sp6) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 (CompactSpace TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube)) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic9 (RegularSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)) : RegularSpace TopologyByExample.ContinuumCube)) fact632 fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic11 (RegularSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube)) fact643 fact645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic7 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact647 fact648 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic9 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact646 fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h1263 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1264 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic9 (TopologicalSpace.SeparableSpace (sp6)) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : TopologicalSpace.SeparableSpace (sp6))) fact643 fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)) : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(FirstCountableTopology (sp6)) :=
  have _h1271 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology TopologyByExample.ContinuumCube)))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic29 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact631 fact632 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h1277 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1278 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space)))) fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic1 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 (CompactSpace TopologyByExample.ContinuumCube) (CountablyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)) : CountablyCompactSpace TopologyByExample.ContinuumCube)) fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.ContinuumCube) (SequentialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact664 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(SequentialSpace (sp6)) :=
  have _h1286 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1287 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((SequentialSpace (sp6)) → (SequentialSpace TopologyByExample.ContinuumCube)) ∧ ((SequentialSpace (sp6)) → (SequentialSpace TopologyByExample.Helly.Space)))) fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h1292 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1293 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)))) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : TopologyByExample.ContainsBetaNat (sp6) :=
  have _h1297 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1298 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ ((«conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp6))))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : T2Space (sp6) :=
  propLogic9 (T2Space (sp6)) (T2Space TopologyByExample.ContinuumCube) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : T2Space (sp6))) fact632 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(SeqCompactSpace (sp6)) :=
  propLogic74 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact669 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic0 (Countable TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)) : Countable TopologyByExample.ContinuumCube)) fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube)) fact672 fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h1308 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1309 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic13 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h1312 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.ContinuumCube)))) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact632 fact653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h1317 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1318 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)))) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h1321 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((CompletelyNormalSpace (sp6)) → (CompletelyNormalSpace TopologyByExample.ContinuumCube)))) fact653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h1326 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1327 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic97 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact631 fact632 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h1332 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1333 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyPathConnectedSpace TopologyByExample.ContinuumCube)) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyConnectedSpace TopologyByExample.ContinuumCube)) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (ZeroDimensionalSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact686 fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1342 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1343 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace TopologyByExample.ContinuumCube) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube)) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 (PreconnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)) : PreconnectedSpace TopologyByExample.ContinuumCube)) fact690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic34 (CompactSpace TopologyByExample.ContinuumCube) (NormalSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)) : NormalSpace TopologyByExample.ContinuumCube)) fact631 fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 (CompactSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact631 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic70 (NormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube)) fact692 fact693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic1 (PreirreducibleSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube)) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic24 (PreconnectedSpace TopologyByExample.ContinuumCube) (ExtremallyDisconnected TopologyByExample.ContinuumCube) (PreirreducibleSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)) : PreirreducibleSpace TopologyByExample.ContinuumCube)) fact691 fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h1360 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic45 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected TopologyByExample.ContinuumCube)))) fact696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic34 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube)) fact631 fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)) : CompletelyRegularSpace TopologyByExample.ContinuumCube)) fact698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.FSpace TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube))) fact699 fact632 fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h1369 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1370 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic59 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)))) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h1374 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h1373 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) h1374 fact653
  exact h1373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h1375 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1376 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace TopologyByExample.ContinuumCube) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) fact631 fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic71 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact704 fact707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h1385 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1386 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic25 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact710 fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h1393 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1394 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact643 fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h1399 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h1400 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic2 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : PreconnectedSpace (sp6) :=
  propLogic9 (PreconnectedSpace (sp6)) (PreconnectedSpace TopologyByExample.ContinuumCube) (PreconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : PreconnectedSpace (sp6))) fact691 fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : CompactSpace (sp6) :=
  propLogic9 (CompactSpace (sp6)) (CompactSpace TopologyByExample.ContinuumCube) (CompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : CompactSpace (sp6))) fact631 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : TopologyByExample.HasClosedPoint (sp8) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.HasClosedPoint (sp8)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ ((«conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : ¬(SecondCountableTopology (sp8)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)) : ((SecondCountableTopology (sp8)) → (SecondCountableTopology TopologyByExample.DoubleArrow)))) fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : ¬(SecondCountableTopology (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp8)) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : ¬(Finite (sp0)) :=
  propLogic1 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h1430 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space)) fact729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h1437 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact736 fact728 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact728 fact735 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp8)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)))) fact730 fact733 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp8) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (sp8) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)))) fact720 fact721 fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp8)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact747 fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)) : ((TopologicalSpace.MetrizableSpace (sp8)) → (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)))) fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp8)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact736 fact728 fact734 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact730 fact733 fact751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact720 fact721 fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact736 fact728 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : ¬(FirstCountableTopology (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp8)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp8)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : ¬(SequentialSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp8)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0)) → (SequentialSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic65 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp8)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : FirstCountableTopology (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow))) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : FrechetUrysohnSpace (sp8) :=
  propLogic4 (FirstCountableTopology (sp8)) (FrechetUrysohnSpace (sp8)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp8)) : FrechetUrysohnSpace (sp8))) fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : TopologyByExample.RadialSpace (sp8) :=
  propLogic4 (FrechetUrysohnSpace (sp8)) (TopologyByExample.RadialSpace (sp8)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)) : TopologyByExample.RadialSpace (sp8))) fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact735 fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : TopologyByExample.RadialSpace (sp0) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp8)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact766 fact767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1504 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1503 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1504 fact769
    exact h1503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1507 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1506 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h1507 fact769
    exact h1506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1509 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1502 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic11 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h1509 fact770 fact772
    exact h1502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : SeqCompactSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow))) fact773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic4 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact775 fact776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact777 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : SeqCompactSpace (sp0) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp8)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact774 fact778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : ¬(Finite (sp8)) :=
  propLogic1 (Finite (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic12 (Finite (sp8)) (TopologyByExample.HasNontrivialConvergentSequence (sp8)) (SeqCompactSpace (sp8)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp8)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (sp8))) fact774 fact780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic171 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic14 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.ContainsBetaNat (sp8)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow))) fact785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact787 fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact789 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (sp8)) ∨ (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact786 fact790
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact776 fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp8)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp8)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1555 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1554 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1555 fact771 fact770 fact763
    exact h1554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic34 (CompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)) : NormalSpace TopologyByExample.DoubleArrow)) fact771 fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic127 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (PerfectlyNormalSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 _ _ ↦ («conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : PerfectlyNormalSpace TopologyByExample.DoubleArrow)) fact797 fact798 fact801 fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : PerfectlyNormalSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : CompletelyNormalSpace (sp8) :=
  propLogic3 (CompletelyNormalSpace (sp8)) (PerfectlyNormalSpace (sp8)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp8)) : CompletelyNormalSpace (sp8))) fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact788 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : CompletelyNormalSpace (sp0) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp8)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact805 fact806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic62 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp8)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic4 (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (LindelofSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)) : LindelofSpace TopologyByExample.DoubleArrow)) fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : LindelofSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)) : (LindelofSpace (sp8)) ↔ (LindelofSpace TopologyByExample.DoubleArrow))) fact812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : CountablyCompactSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)) : (CountablyCompactSpace (sp8)) ↔ (CountablyCompactSpace TopologyByExample.DoubleArrow))) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : CompactSpace (sp8) :=
  propLogic79 (CompactSpace (sp8)) (CountablyCompactSpace (sp8)) (LindelofSpace (sp8)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp8)) : CompactSpace (sp8))) fact813 fact814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : T2Space (sp8) :=
  propLogic4 (T2Space TopologyByExample.DoubleArrow) (T2Space (sp8)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space (sp8))) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : ¬(Countable (sp8)) :=
  propLogic71 (Countable (sp8)) (FirstCountableTopology (sp8)) (SecondCountableTopology (sp8)) (fun _ _ ↦ («conditional_rule.countable-first-countable-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact764 fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic18 (CompactSpace (sp8)) (Countable (sp8)) (FirstCountableTopology (sp8)) (TopologyByExample.ScatteredSpace (sp8)) (T2Space (sp8)) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp8)) : Countable (sp8))) fact815 fact816 fact764 fact817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp8)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.PathPreconnectedSpace (sp8)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : PreconnectedSpace (sp8) :=
  propLogic3 (PreconnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp8)) : PreconnectedSpace (sp8))) fact820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ¬(IndiscreteTopology (sp8)) :=
  propLogic1 (IndiscreteTopology (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic8 (PreconnectedSpace (sp8)) (IndiscreteTopology (sp8)) (ZeroDimensionalSpace (sp8)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)) : IndiscreteTopology (sp8))) fact821 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp8)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact728 fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : T2Space (sp0) :=
  propLogic64 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp8)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0)) → (T2Space (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact816 fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : ¬(DiscreteTopology (sp8)) :=
  propLogic1 (DiscreteTopology (sp8)) (TopologicalSpace.MetrizableSpace (sp8)) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (sp8)) : TopologicalSpace.MetrizableSpace (sp8))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic8 (PreconnectedSpace (sp8)) (DiscreteTopology (sp8)) (TotallyDisconnectedSpace (sp8)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp8)) : DiscreteTopology (sp8))) fact821 fact827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic0 (TotallyDisconnectedSpace (sp8)) (TotallySeparatedSpace (sp8)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp8)) : TotallyDisconnectedSpace (sp8))) fact828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp8)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic71 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact826 fact830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic42 (CompactSpace (sp8)) (TopologyByExample.ContainsBetaNat (sp8)) (TopologyByExample.FSpace (sp8)) (Finite (sp8)) (T2Space (sp8)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp8)) (h4 := h4) : TopologyByExample.ContainsBetaNat (sp8))) fact815 fact816 fact780 fact786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic172 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic61 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact836 fact239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact834 fact837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact839 : PreconnectedSpace (sp0) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp8)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact821 fact838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact840 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact841 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact842 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic33 (DiscreteTopology TopologyByExample.DoubleArrow) (LocallyConnectedSpace TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact840 fact841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact843 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)) : ((LocallyConnectedSpace (sp8)) → (LocallyConnectedSpace TopologyByExample.DoubleArrow)))) fact842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact844 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-locally-connected» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp8)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0)) → (LocallyConnectedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact845 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1639 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h1620 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic24 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) h1639 fact839 fact844
  exact h1620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact846 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact847 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact798 fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact848 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow))) fact847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact849 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp8)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact850 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact747 fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact851 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow))) fact850
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact852 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic63 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp8)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact853 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact730 fact733 fact736 fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact854 : CompactSpace (sp0) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp8)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0)) → (CompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact720 fact721 fact815 fact853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact855 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact856 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic7 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact771 fact800 fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact857 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow))) fact856
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact858 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow))) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact859 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact860 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact861 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact862 : SequentialSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)) : (SequentialSpace (sp8)) ↔ (SequentialSpace TopologyByExample.DoubleArrow))) fact861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact863 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1677 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h1676 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic9 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h1677 fact770 fact747
    exact h1676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact864 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact863
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact865 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic158 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : ((CompactSpace TopologyByExample.DoubleArrow) → (T2Space TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace (sp8))) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (T2Space TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace (sp8)) → (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)))) fact771 fact800 fact864
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact866 : HereditarilyLindelofSpace (sp8) :=
  propLogic9 (HereditarilyLindelofSpace (sp8)) (LindelofSpace (sp8)) (PerfectlyNormalSpace (sp8)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp8)) : HereditarilyLindelofSpace (sp8))) fact813 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact867 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact868 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic9 (RegularSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)) : RegularSpace TopologyByExample.DoubleArrow)) fact800 fact867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact869 : RegularSpace (sp8) :=
  propLogic4 (RegularSpace TopologyByExample.DoubleArrow) (RegularSpace (sp8)) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)) : RegularSpace (sp8))) fact868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact870 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic34 (HereditarilyLindelofSpace (sp8)) (TopologyByExample.HereditarilyParacompactSpace (sp8)) (RegularSpace (sp8)) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp8)) : TopologyByExample.HereditarilyParacompactSpace (sp8))) fact866 fact869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact871 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow))) fact863
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact872 : ¬(PreirreducibleSpace (sp8)) :=
  propLogic1 (PreirreducibleSpace (sp8)) (LocallyConnectedSpace (sp8)) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (sp8)) : LocallyConnectedSpace (sp8))) fact843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact873 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic24 (PreconnectedSpace (sp8)) (ExtremallyDisconnected (sp8)) (PreirreducibleSpace (sp8)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp8)) : PreirreducibleSpace (sp8))) fact821 fact872
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact874 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact875 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) : ((∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (Finite TopologyByExample.DoubleArrow)))) fact874
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact876 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic71 (TopologyByExample.DyadicSpace (sp8)) (FirstCountableTopology (sp8)) (TopologicalSpace.MetrizableSpace (sp8)) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (sp8)) : TopologicalSpace.MetrizableSpace (sp8))) fact764 fact749
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact4, fact12, fact18, fact24, fact28, fact32, fact33, fact40, fact43, fact46, fact47, fact42, fact53, fact58, fact61, fact62, fact65, fact67, fact69, fact72, fact76, fact79, fact84, fact85, fact91, fact95, fact98, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact4) (dec_false fact12) (dec_true fact18) (dec_true fact24) (dec_false fact28) (dec_true fact32) (dec_true fact33) (dec_false fact40) (dec_false fact43) (dec_false fact46) (dec_false fact47) (dec_false fact42) (dec_true fact53) (dec_true fact58) (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact72) (dec_false fact76) (dec_false fact79) (dec_false fact84) (dec_false fact85) (dec_false fact91) (dec_false fact95) (dec_false fact98) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact105, fact60⟩, realises3⟩
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨fact110, fact114, fact117, fact122, fact126, fact113, fact127, fact129, fact133, fact136, fact138, fact139, fact140, fact143, fact144, fact147, fact149, fact150, fact152, fact154, fact158, fact160, fact161, fact164, fact165, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false fact110) (dec_false fact114) (dec_false fact117) (dec_true fact122) (dec_false fact126) (dec_false fact113) (dec_false fact127) (dec_false fact129) (dec_false fact133) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_true fact144) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact164) (dec_false fact165) (dec_false fact168) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨fact171, fact175⟩, realises15⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact179, fact189, fact190, fact191, fact194, fact188, fact198, fact199, fact202, fact203, fact205, fact207, fact210, fact212, fact222, fact225, fact228, fact229, fact231, fact237, fact244, fact247, fact252, fact257, fact259, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact179) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact194) (dec_false fact188) (dec_false fact198) (dec_false fact199) (dec_false fact202) (dec_false fact203) (dec_false fact205) (dec_true fact207) (dec_true fact210) (dec_true fact212) (dec_false fact222) (dec_false fact225) (dec_false fact228) (dec_true fact229) (dec_false fact231) (dec_false fact237) (dec_false fact244) (dec_false fact247) (dec_false fact252) (dec_false fact257) (dec_false fact259) (dec_false fact262) (dec_false fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact265, fact267⟩, realises21⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact270, fact277, fact278, fact286, fact290, fact276, fact292, fact293, fact296, fact297, fact299, fact302, fact306, fact307, fact312, fact314, fact316, fact320, fact322, fact324, fact330, fact333, fact336, fact339, fact341, fact344, fact345, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact270) (dec_false fact277) (dec_false fact278) (dec_true fact286) (dec_false fact290) (dec_false fact276) (dec_false fact292) (dec_false fact293) (dec_false fact296) (dec_false fact297) (dec_false fact299) (dec_true fact302) (dec_true fact306) (dec_true fact307) (dec_false fact312) (dec_false fact314) (dec_false fact316) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_true fact330) (dec_false fact333) (dec_false fact336) (dec_false fact339) (dec_false fact341) (dec_false fact344) (dec_false fact345) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact359, fact360⟩, realises35⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact362, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact383, fact385, fact386, fact382, fact389, fact390, fact394, fact395, fact398, fact402, fact403, fact406, fact410, fact411, fact412, fact413, fact414, fact418, fact419, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact383) (dec_false fact385) (dec_false fact386) (dec_false fact382) (dec_true fact389) (dec_true fact390) (dec_false fact394) (dec_false fact395) (dec_false fact398) (dec_false fact402) (dec_false fact403) (dec_true fact406) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact418) (dec_false fact419) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact424, fact393⟩, realises56⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨fact427, fact430, fact433, fact425, fact435, fact429, fact428, fact436, fact440, fact444, fact447, fact448, fact443, fact442, fact446, fact449, fact451, fact450, fact452, fact453, fact457, fact437, fact445, fact458, fact434, fact460, fact459, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false fact427) (dec_false fact430) (dec_false fact433) (dec_false fact425) (dec_false fact435) (dec_false fact429) (dec_false fact428) (dec_false fact436) (dec_false fact440) (dec_false fact444) (dec_false fact447) (dec_false fact448) (dec_false fact443) (dec_false fact442) (dec_true fact446) (dec_false fact449) (dec_false fact451) (dec_false fact450) (dec_false fact452) (dec_false fact453) (dec_true fact457) (dec_true fact437) (dec_true fact445) (dec_false fact458) (dec_false fact434) (dec_false fact460) (dec_false fact459) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨fact431, fact432⟩, realises71⟩
-- 0001000000011100010010010000: lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨fact269, fact463, fact274, fact279, fact289, fact275, fact291, fact288, fact295, fact294, fact298, fact273, fact304, fact268, fact309, fact313, fact315, fact308, fact321, fact323, fact325, fact332, fact335, fact272, fact340, fact343, fact342, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false fact269) (dec_false fact463) (dec_false fact274) (dec_true fact279) (dec_false fact289) (dec_false fact275) (dec_false fact291) (dec_false fact288) (dec_false fact295) (dec_false fact294) (dec_false fact298) (dec_true fact273) (dec_true fact304) (dec_true fact268) (dec_false fact309) (dec_false fact313) (dec_false fact315) (dec_true fact308) (dec_false fact321) (dec_false fact323) (dec_true fact325) (dec_false fact332) (dec_false fact335) (dec_true fact272) (dec_false fact340) (dec_false fact343) (dec_false fact342) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨fact287, fact271⟩, realises80⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact467, fact471, fact469, fact465, fact474, fact478, fact480, fact483, fact484, fact486, fact485, fact487, fact488, fact489, fact468, fact473, fact490, fact472, fact491, fact492, fact475, fact494, fact493, fact495, fact479, fact496, fact497, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact467) (dec_false fact471) (dec_false fact469) (dec_false fact465) (dec_false fact474) (dec_false fact478) (dec_true fact480) (dec_false fact483) (dec_false fact484) (dec_false fact486) (dec_false fact485) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_true fact468) (dec_false fact473) (dec_false fact490) (dec_false fact472) (dec_false fact491) (dec_false fact492) (dec_true fact475) (dec_false fact494) (dec_false fact493) (dec_false fact495) (dec_true fact479) (dec_false fact496) (dec_false fact497) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact481, fact482⟩, realises88⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact501, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact514, fact519, fact523, fact524, fact528, fact531, fact533, fact534, fact540, fact539, fact541, fact543, fact546, fact549, fact553, fact554, fact555, fact557, fact513, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact501) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact514) (dec_true fact519) (dec_true fact523) (dec_true fact524) (dec_true fact528) (dec_true fact531) (dec_false fact533) (dec_false fact534) (dec_false fact540) (dec_false fact539) (dec_false fact541) (dec_false fact543) (dec_true fact546) (dec_false fact549) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact557) (dec_true fact513) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact561, fact532⟩, realises104⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact565, fact569, fact571, fact575, fact577, fact581, fact583, fact584, fact586, fact587, fact592, fact593, fact595, fact598, fact600, fact603, fact608, fact607, fact610, fact612, fact614, fact617, fact620, fact622, fact625, fact626, fact585, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact565) (dec_false fact569) (dec_true fact571) (dec_true fact575) (dec_false fact577) (dec_false fact581) (dec_false fact583) (dec_false fact584) (dec_true fact586) (dec_true fact587) (dec_true fact592) (dec_true fact593) (dec_true fact595) (dec_true fact598) (dec_false fact600) (dec_false fact603) (dec_false fact608) (dec_false fact607) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_false fact617) (dec_false fact620) (dec_false fact622) (dec_false fact625) (dec_true fact626) (dec_true fact585) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact630, fact599⟩, realises111⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact638, fact641, fact642, fact652, fact656, fact658, fact659, fact660, fact663, fact666, fact668, fact662, fact671, fact675, fact669, fact676, fact678, fact679, fact681, fact683, fact688, fact697, fact701, fact703, fact709, fact712, fact714, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact638) (dec_false fact641) (dec_false fact642) (dec_true fact652) (dec_false fact656) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact663) (dec_false fact666) (dec_false fact668) (dec_false fact662) (dec_false fact671) (dec_true fact675) (dec_true fact669) (dec_false fact676) (dec_false fact678) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact688) (dec_false fact697) (dec_false fact701) (dec_false fact703) (dec_false fact709) (dec_false fact712) (dec_false fact714) (dec_true fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact719, fact670⟩, realises137⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact725, fact742, fact744, fact746, fact750, fact741, fact753, fact756, fact758, fact760, fact762, fact768, fact779, fact782, fact791, fact794, fact796, fact807, fact810, fact819, fact824, fact831, fact833, fact845, fact846, fact849, fact852, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact725) (dec_false fact742) (dec_false fact744) (dec_false fact746) (dec_false fact750) (dec_false fact741) (dec_false fact753) (dec_false fact756) (dec_false fact758) (dec_false fact760) (dec_false fact762) (dec_true fact768) (dec_true fact779) (dec_true fact782) (dec_false fact791) (dec_false fact794) (dec_false fact796) (dec_true fact807) (dec_false fact810) (dec_false fact819) (dec_false fact824) (dec_false fact831) (dec_false fact833) (dec_false fact845) (dec_false fact846) (dec_false fact849) (dec_false fact852) (dec_true fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact854, fact826⟩, realises138⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨fact780, fact817, fact855, fact857, fact749, fact858, fact859, fact764, fact765, fact862, fact865, fact766, fact774, fact781, fact786, fact804, fact870, fact805, fact871, fact818, fact823, fact873, fact832, fact875, fact876, fact848, fact851, fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false fact780) (dec_false fact817) (dec_true fact855) (dec_true fact857) (dec_false fact749) (dec_true fact858) (dec_true fact859) (dec_true fact764) (dec_true fact765) (dec_true fact862) (dec_true fact865) (dec_true fact766) (dec_true fact774) (dec_true fact781) (dec_false fact786) (dec_true fact804) (dec_true fact870) (dec_true fact805) (dec_true fact871) (dec_false fact818) (dec_false fact823) (dec_false fact873) (dec_false fact832) (dec_false fact875) (dec_false fact876) (dec_false fact848) (dec_false fact851) (dec_true fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact815, fact816⟩, realises144⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
